# Alchitry Vivado Board Files

Vivado board support packages (`board.xml`, `part0_pins.xml`, `preset.xml`, `mig.prj`, `xitem.json`) and master `.xdc` constraint files for Alchitry Artix-7 FPGA boards.

> **Note:** Alchitry Cu / Cu V2 boards use Lattice iCE40 FPGAs and are not supported by Vivado. Use [Alchitry Labs](https://github.com/alchitry/Alchitry-Labs-V2) or IceCube2 / IceStorm for Cu boards.

## Supported Boards

| Board | Board Folder | FPGA Part | DDR3L (256 MB) | Master XDC |
|---|---|---|---|---|
| **Alchitry Au** | `boards/Alchitry/au/1.0` | `xc7a35tftg256-1` | `AS4C128M16DLB-12BCN` (650 MT/s) | [`xdc/alchitry_au.xdc`](xdc/alchitry_au.xdc) |
| **Alchitry Au+** | `boards/Alchitry/au-plus/1.0` | `xc7a100tftg256-1` | `AS4C128M16DLB-12BCN` (650 MT/s) | [`xdc/alchitry_au_plus.xdc`](xdc/alchitry_au_plus.xdc) |
| **Alchitry Au V2 35T** | `boards/Alchitry/au-v2-35t/1.0` | `xc7a35tftg256-2` | `MT41K128M16JT-125:K` (800 MT/s) | [`xdc/alchitry_au_v2_35t.xdc`](xdc/alchitry_au_v2_35t.xdc) |
| **Alchitry Au V2 50T** | `boards/Alchitry/au-v2-50t/1.0` | `xc7a50tftg256-2` | `MT41K128M16JT-125:K` (800 MT/s) | [`xdc/alchitry_au_v2_50t.xdc`](xdc/alchitry_au_v2_50t.xdc) |
| **Alchitry Pt V2 100T** | `boards/Alchitry/pt-v2-100t/1.0` | `xc7a100tfgg484-2` | `MT41K128M16JT-125:K` (800 MT/s) | [`xdc/alchitry_pt_v2_100t.xdc`](xdc/alchitry_pt_v2_100t.xdc) |
| **Alchitry Pt V2 200T** | `boards/Alchitry/pt-v2-200t/1.0` | `xc7a200tfbg484-2` | `MT41K128M16JT-125:K` (800 MT/s) | [`xdc/alchitry_pt_v2_200t.xdc`](xdc/alchitry_pt_v2_200t.xdc) |

### Included Board Interfaces

Each board package exposes the following interfaces in Vivado IP Integrator (Block Design):

- **`sys_clock`** — 100 MHz single-ended 3.3V oscillator (`clk_wiz` preset, active-low reset)
- **`reset`** — Active-low onboard reset push button (`proc_sys_reset`)
- **`led_8bits`** — 8 onboard user LEDs (`axi_gpio` 8-bit output preset)
- **`usb_uart`** — FTDI USB-to-UART bridge (`axi_uartlite` 115200 baud preset)
- **`qspi_flash`** — Onboard SPI flash (`axi_quad_spi` with internal `STARTUPE2` for `CCLK`)
- **`ddr3_sdram`** — 256 MB DDR3L SDRAM (`mig_7series` with board-specific `mig.prj`)

### Element XDC Constraints

Ready-to-use `.xdc` constraint files for Alchitry expansion elements are located in [`xdc/elements/`](xdc/elements/):

- **Au / Au+ (V1):** `io_v1_au.xdc`, `ft_v1_au.xdc`
- **Au V2 (35T / 50T):** `io_v2_au_v2.xdc`, `ft_v2_au_v2.xdc`, `ft_plus_v2_au_v2.xdc`, `hd_v2_au_v2.xdc`
- **Pt V2 (100T / 200T, Top):** `io_v2_pt_v2.xdc`, `ft_v2_pt_v2.xdc`, `ft_plus_v2_pt_v2.xdc`, `hd_v2_pt_v2.xdc`

## Installation in Vivado

### Option 1: Configure `board.repoPaths` (Recommended)

Clone this repository anywhere on your machine:

```bash
git clone https://github.com/alchitry/vivado-boards.git
```

Then add the `boards` directory to Vivado's `Vivado_init.tcl` startup script:

- **Linux:** `~/.Xilinx/Vivado/Vivado_init.tcl`
- **Windows:** `%APPDATA%\Xilinx\Vivado\Vivado_init.tcl`

Add the following line (adjusting the path to where you cloned this repo):

```tcl
set_param board.repoPaths [concat [get_param board.repoPaths] [list "/path/to/vivado-boards/boards"]]
```

Restart Vivado. All Alchitry boards will now appear under **New Project → Default Part → Boards** (filter Vendor by `alchitry.com`).

### Option 2: Per-Project Tcl Setting

In the Vivado Tcl Console (or your build script), run before `create_project`:

```tcl
set_param board.repoPaths [list "/path/to/vivado-boards/boards"]
```

You can verify that Vivado discovered the boards with:

```tcl
get_board_parts *alchitry*
```

### Option 3: Copy into Vivado Installation Directory

Copy the contents of `boards/Alchitry/` into your Vivado installation's board files folder:

- `<Vivado_Install>/<version>/data/boards/board_files/` (older Vivado releases)
- `<Vivado_Install>/<version>/data/xhub/boards/XilinxBoardStore/boards/Alchitry/` (newer Vivado releases)

## Notes on DDR3 MIG (`mig.prj`)

The `mig.prj` files included in each board package are preconfigured for **Vivado IP Integrator (AXI4 interface, 128-bit data width, active-low `sys_rst`)**, matching the board's active-low reset button so Block Automation works out of the box.

Because the onboard 100 MHz oscillator is located in Bank 14 while the DDR3L SDRAM is in Bank 15, `mig.prj` uses **No Buffer** for `sys_clk_i` (100 MHz) and `clk_ref_i` (200 MHz). In a Block Design, connect a `clk_wiz` driven by `sys_clock` to generate both clocks (100 MHz and 200 MHz) and feed them into `mig_7series`.

If you prefer the **Native** MIG interface for pure RTL designs, open the MIG IP customization wizard after instantiating it and switch the interface type from AXI4 to Native (all pin assignments and DDR3 timing parameters are preserved).

## XilinxBoardStore Compatibility

The `boards/Alchitry/<board>/<version>/` directory structure and `xitem.json` metadata follow AMD's [`Xilinx/XilinxBoardStore`](https://github.com/Xilinx/XilinxBoardStore) layout so these packages can be submitted upstream to the Vivado Board Store.

## Validation

Run the repository validation script to verify XML syntax, `xitem.json` metadata, pin index / connection consistency, MIG target parts, and duplicate LOC checks across all board packages and `.xdc` files:

```bash
python3 scripts/validate.py
```

## License

MIT License — see [`LICENSE`](LICENSE) for details.
