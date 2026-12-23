#!/usr/bin/env python3
"""Validate Alchitry Vivado board packages and XDC files."""

from __future__ import annotations

import json
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BOARDS_DIR = ROOT / "boards" / "Alchitry"
XDC_DIR = ROOT / "xdc"

errors: list[str] = []


def fail(msg: str) -> None:
    errors.append(msg)
    print(f"ERROR: {msg}", file=sys.stderr)


def normalize_mig_part(mig_target: str) -> str:
    # Convert "xc7a35t-ftg256/-2" -> "xc7a35tftg256-2"
    m = re.match(r"^([a-z0-9]+)-([a-z0-9]+)/(-[0-9a-z]+)$", mig_target.strip().lower())
    if not m:
        return mig_target.strip().lower()
    return f"{m.group(1)}{m.group(2)}{m.group(3)}"


def validate_board(board_dir: Path) -> None:
    rel = board_dir.relative_to(ROOT)
    required = ["board.xml", "part0_pins.xml", "preset.xml", "mig.prj", "xitem.json"]
    for name in required:
        if not (board_dir / name).is_file():
            fail(f"{rel}: missing required file {name}")
            return

    # 1. Parse XML files
    try:
        board_root = ET.parse(board_dir / "board.xml").getroot()
        pins_root = ET.parse(board_dir / "part0_pins.xml").getroot()
        preset_root = ET.parse(board_dir / "preset.xml").getroot()
        mig_root = ET.parse(board_dir / "mig.prj").getroot()
    except ET.ParseError as exc:
        fail(f"{rel}: XML parse error: {exc}")
        return

    # 2. Parse xitem.json
    try:
        xitem = json.loads((board_dir / "xitem.json").read_text(encoding="utf-8"))
        infra = xitem["config"]["items"][0]["infra"]
    except Exception as exc:
        fail(f"{rel}: invalid xitem.json: {exc}")
        return

    board_name = board_root.attrib.get("name", "")
    file_version = (board_root.findtext("file_version") or "").strip()
    if board_name != board_dir.parent.name:
        fail(f"{rel}: board.xml name '{board_name}' != folder '{board_dir.parent.name}'")
    if file_version != board_dir.name:
        fail(f"{rel}: file_version '{file_version}' != folder '{board_dir.name}'")
    if infra.get("name") != board_name:
        fail(f"{rel}: xitem.json infra.name '{infra.get('name')}' != '{board_name}'")
    if infra.get("revision") != file_version:
        fail(f"{rel}: xitem.json infra.revision '{infra.get('revision')}' != '{file_version}'")

    # 3. Check FPGA part consistency across board.xml, part0_pins.xml, and mig.prj
    part0 = board_root.find("./components/component[@name='part0']")
    if part0 is None:
        fail(f"{rel}: missing component 'part0' in board.xml")
        return
    fpga_part = part0.attrib.get("part_name", "")
    pins_part = pins_root.attrib.get("part_name", "")
    mig_part = normalize_mig_part(mig_root.findtext("TargetFPGA") or "")
    if fpga_part != pins_part:
        fail(f"{rel}: part0 part_name '{fpga_part}' != part0_pins.xml '{pins_part}'")
    if fpga_part.lower() != mig_part:
        fail(f"{rel}: part0 part_name '{fpga_part}' != mig.prj TargetFPGA '{mig_part}'")

    # 4. Validate part0_pins.xml pins (unique index, name, and loc)
    pin_by_name: dict[str, tuple[int, str]] = {}
    pin_by_index: dict[int, str] = {}
    seen_locs: dict[str, str] = {}
    for pin in pins_root.findall("./pins/pin"):
        idx = int(pin.attrib["index"])
        name = pin.attrib["name"]
        loc = pin.attrib["loc"]
        if idx in pin_by_index:
            fail(f"{rel}: duplicate pin index {idx} in part0_pins.xml")
        if name in pin_by_name:
            fail(f"{rel}: duplicate pin name '{name}' in part0_pins.xml")
        if loc in seen_locs:
            fail(f"{rel}: duplicate LOC '{loc}' in part0_pins.xml ({seen_locs[loc]} and {name})")
        pin_by_index[idx] = name
        pin_by_name[name] = (idx, loc)
        seen_locs[loc] = name

    # Check DDR pins in mig.prj don't collide with part0_pins.xml LOCs
    mig_locs: set[str] = set()
    for pin in mig_root.findall("./Controller/PinSelection/Pin"):
        loc = pin.attrib["PADName"]
        if loc in mig_locs:
            fail(f"{rel}: duplicate DDR PADName '{loc}' in mig.prj")
        if loc in seen_locs:
            fail(f"{rel}: DDR PADName '{loc}' collides with part0_pins.xml pin '{seen_locs[loc]}'")
        mig_locs.add(loc)
    if len(mig_locs) != 48:
        fail(f"{rel}: expected 48 DDR3 pins in mig.prj, found {len(mig_locs)}")

    # 5. Validate presets referenced by board.xml
    preset_names = {
        p.attrib["preset_proc_name"]
        for p in preset_root.findall("./ip_preset")
        if "preset_proc_name" in p.attrib
    }
    component_names = {
        c.attrib["name"]
        for c in board_root.findall("./components/component")
        if "name" in c.attrib
    }

    for iface in part0.findall("./interfaces/interface"):
        iname = iface.attrib["name"]
        of_comp = iface.attrib.get("of_component", "")
        if of_comp not in component_names:
            fail(f"{rel}: interface '{iname}' references missing component '{of_comp}'")
        preset_proc = iface.attrib.get("preset_proc")
        if preset_proc and preset_proc not in preset_names:
            fail(f"{rel}: interface '{iname}' references missing preset_proc '{preset_proc}'")
        for pmap in iface.findall(".//pin_map"):
            cpin = pmap.attrib["component_pin"]
            if cpin not in pin_by_name:
                fail(f"{rel}: interface '{iname}' references missing component_pin '{cpin}'")

    # 6. Validate connection ranges against part0_pins.xml indices
    for conn in board_root.findall("./connections/connection"):
        c1 = conn.attrib["component1"]
        c2 = conn.attrib["component2"]
        if c1 not in component_names or c2 not in component_names:
            fail(f"{rel}: connection '{conn.attrib['name']}' references unknown component")
        for cmap in conn.findall("./connection_map"):
            st1, end1 = int(cmap.attrib["c1_st_index"]), int(cmap.attrib["c1_end_index"])
            st2, end2 = int(cmap.attrib["c2_st_index"]), int(cmap.attrib["c2_end_index"])
            if (end1 - st1) != (end2 - st2):
                fail(f"{rel}: connection_map '{cmap.attrib['name']}' mismatched index widths")
            for idx in range(st1, end1 + 1):
                if idx not in pin_by_index:
                    fail(f"{rel}: connection_map '{cmap.attrib['name']}' references missing pin index {idx}")

    # 7. Verify MIG preset file reference exists
    for param in preset_root.findall(".//user_parameter[@value_type='file']"):
        fpath = board_dir / param.attrib["value"]
        if not fpath.is_file():
            fail(f"{rel}: preset references missing file '{param.attrib['value']}'")


def validate_xdc(xdc_path: Path) -> None:
    rel = xdc_path.relative_to(ROOT)
    text = xdc_path.read_text(encoding="utf-8")
    locs: dict[str, str] = {}
    ports: set[str] = set()
    for lineno, line in enumerate(text.splitlines(), start=1):
        m = re.search(r"PACKAGE_PIN\s+([A-Z]+\d+)\b.*\[get_ports\s+\{\s*([^\}\s]+)\s*\}\]", line)
        if not m:
            continue
        loc, port = m.group(1), m.group(2)
        if loc in locs:
            fail(f"{rel}:{lineno}: duplicate PACKAGE_PIN '{loc}' (already assigned to '{locs[loc]}')")
        if port in ports:
            fail(f"{rel}:{lineno}: duplicate port name '{port}'")
        locs[loc] = port
        ports.add(port)
    if not locs:
        fail(f"{rel}: no PACKAGE_PIN constraints found")


def main() -> int:
    board_dirs = sorted(p.parent for p in BOARDS_DIR.glob("*/*/board.xml"))
    if not board_dirs:
        fail("No board.xml files found under boards/Alchitry/")
    for bdir in board_dirs:
        validate_board(bdir)

    xdc_files = sorted(XDC_DIR.rglob("*.xdc"))
    if not xdc_files:
        fail("No .xdc files found under xdc/")
    for xdc in xdc_files:
        validate_xdc(xdc)

    if errors:
        print(f"\nValidation FAILED with {len(errors)} error(s).", file=sys.stderr)
        return 1

    print(f"Validation PASSED: {len(board_dirs)} board packages and {len(xdc_files)} XDC files verified.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
