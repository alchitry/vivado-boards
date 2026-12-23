## Master XDC constraint file for the Alchitry Au V2 50T (xc7a50tftg256-2)
##
## To use in a Vivado project:
##   1. Add this file to your project constraints.
##   2. Uncomment the lines for the signals used in your top-level module.
##   3. Rename the port names in [get_ports { ... }] to match your design.
##
## Note: DDR3L SDRAM (Bank 15, 1.35V) pins are managed by the Vivado MIG IP
##       (see boards/Alchitry/au-v2-50t/1.0/mig.prj).

## Configuration / Bitstream settings
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 66 [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]
set_property BITSTREAM.CONFIG.SPI_32BIT_ADDR NO [current_design]
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property BITSTREAM.CONFIG.SPI_FALL_EDGE YES [current_design]

## 100 MHz System Clock
# set_property -dict { PACKAGE_PIN N14  IOSTANDARD LVCMOS33 } [get_ports { clk }]; # Bank 14
# create_clock -add -name sys_clk_pin -period 10.000 -waveform {0 5} [get_ports { clk }];

## Reset Button (Active Low)
# set_property -dict { PACKAGE_PIN P6   IOSTANDARD LVCMOS33 } [get_ports { rst_n }]; # Bank 14

## Onboard LEDs
# set_property -dict { PACKAGE_PIN K13  IOSTANDARD LVCMOS33 } [get_ports { led[0] }]; # LED0, Bank 14
# set_property -dict { PACKAGE_PIN K12  IOSTANDARD LVCMOS33 } [get_ports { led[1] }]; # LED1, Bank 14
# set_property -dict { PACKAGE_PIN L14  IOSTANDARD LVCMOS33 } [get_ports { led[2] }]; # LED2, Bank 14
# set_property -dict { PACKAGE_PIN L13  IOSTANDARD LVCMOS33 } [get_ports { led[3] }]; # LED3, Bank 14
# set_property -dict { PACKAGE_PIN M15  IOSTANDARD LVCMOS33 } [get_ports { led[4] }]; # LED4, Bank 14
# set_property -dict { PACKAGE_PIN M14  IOSTANDARD LVCMOS33 } [get_ports { led[5] }]; # LED5, Bank 14
# set_property -dict { PACKAGE_PIN M12  IOSTANDARD LVCMOS33 } [get_ports { led[6] }]; # LED6, Bank 14
# set_property -dict { PACKAGE_PIN P14  IOSTANDARD LVCMOS33 } [get_ports { led[7] }]; # LED7, Bank 14

## USB-UART Bridge
# set_property -dict { PACKAGE_PIN P15  IOSTANDARD LVCMOS33 } [get_ports { usb_rx }]; # FTDI -> FPGA, Bank 14
# set_property -dict { PACKAGE_PIN P16  IOSTANDARD LVCMOS33 } [get_ports { usb_tx }]; # FPGA -> FTDI, Bank 14

## Onboard SPI Flash (CCLK is a dedicated configuration pin; drive via STARTUPE2)
# set_property -dict { PACKAGE_PIN J13  IOSTANDARD LVCMOS33 } [get_ports { spi_d[0] }]; # SPI_D0, Bank 14
# set_property -dict { PACKAGE_PIN J14  IOSTANDARD LVCMOS33 } [get_ports { spi_d[1] }]; # SPI_D1, Bank 14
# set_property -dict { PACKAGE_PIN K15  IOSTANDARD LVCMOS33 } [get_ports { spi_d[2] }]; # SPI_D2, Bank 14
# set_property -dict { PACKAGE_PIN K16  IOSTANDARD LVCMOS33 } [get_ports { spi_d[3] }]; # SPI_D3, Bank 14
# set_property -dict { PACKAGE_PIN L12  IOSTANDARD LVCMOS33 } [get_ports { spi_ss }]; # SPI_SS, Bank 14

## XADC Dedicated Analog Input
# set_property PACKAGE_PIN H8   [get_ports { vp_in }]; # Bank 0
# set_property PACKAGE_PIN J7   [get_ports { vn_in }]; # Bank 0

## Bank A Header
# set_property -dict { PACKAGE_PIN N6   IOSTANDARD LVCMOS33 } [get_ports { bank_a3 }]; # A3, Bank 14
# set_property -dict { PACKAGE_PIN P9   IOSTANDARD LVCMOS33 } [get_ports { bank_a4 }]; # A4, Bank 14
# set_property -dict { PACKAGE_PIN M6   IOSTANDARD LVCMOS33 } [get_ports { bank_a5 }]; # A5, Bank 14
# set_property -dict { PACKAGE_PIN N9   IOSTANDARD LVCMOS33 } [get_ports { bank_a6 }]; # A6, Bank 14
# set_property -dict { PACKAGE_PIN J1   IOSTANDARD LVCMOS33 } [get_ports { bank_a9 }]; # A9, Bank 35
# set_property -dict { PACKAGE_PIN L2   IOSTANDARD LVCMOS33 } [get_ports { bank_a10 }]; # A10, Bank 35
# set_property -dict { PACKAGE_PIN K1   IOSTANDARD LVCMOS33 } [get_ports { bank_a11 }]; # A11, Bank 35
# set_property -dict { PACKAGE_PIN L3   IOSTANDARD LVCMOS33 } [get_ports { bank_a12 }]; # A12, Bank 35
# set_property -dict { PACKAGE_PIN H1   IOSTANDARD LVCMOS33 } [get_ports { bank_a15 }]; # A15, Bank 35
# set_property -dict { PACKAGE_PIN K2   IOSTANDARD LVCMOS33 } [get_ports { bank_a16 }]; # A16, Bank 35
# set_property -dict { PACKAGE_PIN H2   IOSTANDARD LVCMOS33 } [get_ports { bank_a17 }]; # A17, Bank 35
# set_property -dict { PACKAGE_PIN K3   IOSTANDARD LVCMOS33 } [get_ports { bank_a18 }]; # A18, Bank 35
# set_property -dict { PACKAGE_PIN E1   IOSTANDARD LVCMOS33 } [get_ports { bank_a21 }]; # A21, Bank 35
# set_property -dict { PACKAGE_PIN H3   IOSTANDARD LVCMOS33 } [get_ports { bank_a22 }]; # A22, Bank 35
# set_property -dict { PACKAGE_PIN F2   IOSTANDARD LVCMOS33 } [get_ports { bank_a23 }]; # A23, Bank 35
# set_property -dict { PACKAGE_PIN J3   IOSTANDARD LVCMOS33 } [get_ports { bank_a24 }]; # A24, Bank 35
# set_property -dict { PACKAGE_PIN G4   IOSTANDARD LVCMOS33 } [get_ports { bank_a27 }]; # A27, Bank 35
# set_property -dict { PACKAGE_PIN H4   IOSTANDARD LVCMOS33 } [get_ports { bank_a28 }]; # A28, Bank 35
# set_property -dict { PACKAGE_PIN G5   IOSTANDARD LVCMOS33 } [get_ports { bank_a29 }]; # A29, Bank 35
# set_property -dict { PACKAGE_PIN H5   IOSTANDARD LVCMOS33 } [get_ports { bank_a30 }]; # A30, Bank 35
# set_property -dict { PACKAGE_PIN G1   IOSTANDARD LVCMOS33 } [get_ports { bank_a33 }]; # A33, Bank 35
# set_property -dict { PACKAGE_PIN J4   IOSTANDARD LVCMOS33 } [get_ports { bank_a34 }]; # A34, Bank 35
# set_property -dict { PACKAGE_PIN G2   IOSTANDARD LVCMOS33 } [get_ports { bank_a35 }]; # A35, Bank 35
# set_property -dict { PACKAGE_PIN J5   IOSTANDARD LVCMOS33 } [get_ports { bank_a36 }]; # A36, Bank 35
# set_property -dict { PACKAGE_PIN C4   IOSTANDARD LVCMOS33 } [get_ports { bank_a39 }]; # A39, Bank 35
# set_property -dict { PACKAGE_PIN D3   IOSTANDARD LVCMOS33 } [get_ports { bank_a40 }]; # A40, Bank 35
# set_property -dict { PACKAGE_PIN D4   IOSTANDARD LVCMOS33 } [get_ports { bank_a41 }]; # A41, Bank 35
# set_property -dict { PACKAGE_PIN E3   IOSTANDARD LVCMOS33 } [get_ports { bank_a42 }]; # A42, Bank 35
# set_property -dict { PACKAGE_PIN E5   IOSTANDARD LVCMOS33 } [get_ports { bank_a45 }]; # A45, Bank 35
# set_property -dict { PACKAGE_PIN F3   IOSTANDARD LVCMOS33 } [get_ports { bank_a46 }]; # A46, Bank 35
# set_property -dict { PACKAGE_PIN F5   IOSTANDARD LVCMOS33 } [get_ports { bank_a47 }]; # A47, Bank 35
# set_property -dict { PACKAGE_PIN F4   IOSTANDARD LVCMOS33 } [get_ports { bank_a48 }]; # A48, Bank 35
# set_property -dict { PACKAGE_PIN A3   IOSTANDARD LVCMOS33 } [get_ports { bank_a51 }]; # A51, Bank 35
# set_property -dict { PACKAGE_PIN D5   IOSTANDARD LVCMOS33 } [get_ports { bank_a52 }]; # A52, Bank 35
# set_property -dict { PACKAGE_PIN B4   IOSTANDARD LVCMOS33 } [get_ports { bank_a53 }]; # A53, Bank 35
# set_property -dict { PACKAGE_PIN D6   IOSTANDARD LVCMOS33 } [get_ports { bank_a54 }]; # A54, Bank 35
# set_property -dict { PACKAGE_PIN A4   IOSTANDARD LVCMOS33 } [get_ports { bank_a57 }]; # A57, Bank 35
# set_property -dict { PACKAGE_PIN B1   IOSTANDARD LVCMOS33 } [get_ports { bank_a58 }]; # A58, Bank 35
# set_property -dict { PACKAGE_PIN A5   IOSTANDARD LVCMOS33 } [get_ports { bank_a59 }]; # A59, Bank 35
# set_property -dict { PACKAGE_PIN C1   IOSTANDARD LVCMOS33 } [get_ports { bank_a60 }]; # A60, Bank 35
# set_property -dict { PACKAGE_PIN D1   IOSTANDARD LVCMOS33 } [get_ports { bank_a63 }]; # A63, Bank 35
# set_property -dict { PACKAGE_PIN A2   IOSTANDARD LVCMOS33 } [get_ports { bank_a64 }]; # A64, Bank 35
# set_property -dict { PACKAGE_PIN E2   IOSTANDARD LVCMOS33 } [get_ports { bank_a65 }]; # A65, Bank 35
# set_property -dict { PACKAGE_PIN B2   IOSTANDARD LVCMOS33 } [get_ports { bank_a66 }]; # A66, Bank 35
# set_property -dict { PACKAGE_PIN C2   IOSTANDARD LVCMOS33 } [get_ports { bank_a69 }]; # A69, Bank 35
# set_property -dict { PACKAGE_PIN C6   IOSTANDARD LVCMOS33 } [get_ports { bank_a70 }]; # A70, Bank 35
# set_property -dict { PACKAGE_PIN C3   IOSTANDARD LVCMOS33 } [get_ports { bank_a71 }]; # A71, Bank 35
# set_property -dict { PACKAGE_PIN C7   IOSTANDARD LVCMOS33 } [get_ports { bank_a72 }]; # A72, Bank 35
# set_property -dict { PACKAGE_PIN B5   IOSTANDARD LVCMOS33 } [get_ports { bank_a75 }]; # A75, Bank 35
# set_property -dict { PACKAGE_PIN A7   IOSTANDARD LVCMOS33 } [get_ports { bank_a76 }]; # A76, Bank 35
# set_property -dict { PACKAGE_PIN B6   IOSTANDARD LVCMOS33 } [get_ports { bank_a77 }]; # A77, Bank 35
# set_property -dict { PACKAGE_PIN B7   IOSTANDARD LVCMOS33 } [get_ports { bank_a78 }]; # A78, Bank 35

## Bank B Header
# set_property -dict { PACKAGE_PIN T8   IOSTANDARD LVCMOS33 } [get_ports { bank_b3 }]; # B3, Bank 14
# set_property -dict { PACKAGE_PIN T10  IOSTANDARD LVCMOS33 } [get_ports { bank_b4 }]; # B4, Bank 14
# set_property -dict { PACKAGE_PIN T7   IOSTANDARD LVCMOS33 } [get_ports { bank_b5 }]; # B5, Bank 14
# set_property -dict { PACKAGE_PIN T9   IOSTANDARD LVCMOS33 } [get_ports { bank_b6 }]; # B6, Bank 14
# set_property -dict { PACKAGE_PIN T5   IOSTANDARD LVCMOS33 } [get_ports { bank_b9 }]; # B9, Bank 14
# set_property -dict { PACKAGE_PIN T12  IOSTANDARD LVCMOS33 } [get_ports { bank_b10 }]; # B10, Bank 14
# set_property -dict { PACKAGE_PIN R5   IOSTANDARD LVCMOS33 } [get_ports { bank_b11 }]; # B11, Bank 14
# set_property -dict { PACKAGE_PIN R12  IOSTANDARD LVCMOS33 } [get_ports { bank_b12 }]; # B12, Bank 14
# set_property -dict { PACKAGE_PIN R7   IOSTANDARD LVCMOS33 } [get_ports { bank_b15 }]; # B15, Bank 14
# set_property -dict { PACKAGE_PIN T13  IOSTANDARD LVCMOS33 } [get_ports { bank_b16 }]; # B16, Bank 14
# set_property -dict { PACKAGE_PIN R6   IOSTANDARD LVCMOS33 } [get_ports { bank_b17 }]; # B17, Bank 14
# set_property -dict { PACKAGE_PIN R13  IOSTANDARD LVCMOS33 } [get_ports { bank_b18 }]; # B18, Bank 14
# set_property -dict { PACKAGE_PIN R8   IOSTANDARD LVCMOS33 } [get_ports { bank_b21 }]; # B21, Bank 14
# set_property -dict { PACKAGE_PIN T15  IOSTANDARD LVCMOS33 } [get_ports { bank_b22 }]; # B22, Bank 14
# set_property -dict { PACKAGE_PIN P8   IOSTANDARD LVCMOS33 } [get_ports { bank_b23 }]; # B23, Bank 14
# set_property -dict { PACKAGE_PIN T14  IOSTANDARD LVCMOS33 } [get_ports { bank_b24 }]; # B24, Bank 14
# set_property -dict { PACKAGE_PIN R11  IOSTANDARD LVCMOS33 } [get_ports { bank_b27 }]; # B27, Bank 14
# set_property -dict { PACKAGE_PIN R16  IOSTANDARD LVCMOS33 } [get_ports { bank_b28 }]; # B28, Bank 14
# set_property -dict { PACKAGE_PIN R10  IOSTANDARD LVCMOS33 } [get_ports { bank_b29 }]; # B29, Bank 14
# set_property -dict { PACKAGE_PIN R15  IOSTANDARD LVCMOS33 } [get_ports { bank_b30 }]; # B30, Bank 14
# set_property -dict { PACKAGE_PIN K5   IOSTANDARD LVCMOS33 } [get_ports { bank_b33 }]; # B33, Bank 35
# set_property -dict { PACKAGE_PIN N16  IOSTANDARD LVCMOS33 } [get_ports { bank_b34 }]; # B34, Bank 14
# set_property -dict { PACKAGE_PIN E6   IOSTANDARD LVCMOS33 } [get_ports { bank_b35 }]; # B35, Bank 35
# set_property -dict { PACKAGE_PIN M16  IOSTANDARD LVCMOS33 } [get_ports { bank_b36 }]; # B36, Bank 14
# set_property -dict { PACKAGE_PIN P11  IOSTANDARD LVCMOS33 } [get_ports { bank_b39 }]; # B39, Bank 14
# set_property -dict { PACKAGE_PIN P13  IOSTANDARD LVCMOS33 } [get_ports { bank_b40 }]; # B40, Bank 14
# set_property -dict { PACKAGE_PIN P10  IOSTANDARD LVCMOS33 } [get_ports { bank_b41 }]; # B41, Bank 14
# set_property -dict { PACKAGE_PIN N13  IOSTANDARD LVCMOS33 } [get_ports { bank_b42 }]; # B42, Bank 14
# set_property -dict { PACKAGE_PIN N12  IOSTANDARD LVCMOS33 } [get_ports { bank_b45 }]; # B45, Bank 14
# set_property -dict { PACKAGE_PIN D9   IOSTANDARD LVCMOS33 } [get_ports { bank_b46 }]; # B46, Bank 15
# set_property -dict { PACKAGE_PIN N11  IOSTANDARD LVCMOS33 } [get_ports { bank_b47 }]; # B47, Bank 14
# set_property -dict { PACKAGE_PIN D10  IOSTANDARD LVCMOS33 } [get_ports { bank_b48 }]; # B48, Bank 15
# set_property -dict { PACKAGE_PIN M1   IOSTANDARD LVCMOS33 } [get_ports { bank_b51 }]; # B51, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN P1   IOSTANDARD LVCMOS33 } [get_ports { bank_b52 }]; # B52, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN M2   IOSTANDARD LVCMOS33 } [get_ports { bank_b53 }]; # B53, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN N1   IOSTANDARD LVCMOS33 } [get_ports { bank_b54 }]; # B54, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN N2   IOSTANDARD LVCMOS33 } [get_ports { bank_b57 }]; # B57, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN R1   IOSTANDARD LVCMOS33 } [get_ports { bank_b58 }]; # B58, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN N3   IOSTANDARD LVCMOS33 } [get_ports { bank_b59 }]; # B59, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN R2   IOSTANDARD LVCMOS33 } [get_ports { bank_b60 }]; # B60, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN P3   IOSTANDARD LVCMOS33 } [get_ports { bank_b63 }]; # B63, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN T2   IOSTANDARD LVCMOS33 } [get_ports { bank_b64 }]; # B64, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN P4   IOSTANDARD LVCMOS33 } [get_ports { bank_b65 }]; # B65, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN R3   IOSTANDARD LVCMOS33 } [get_ports { bank_b66 }]; # B66, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN M4   IOSTANDARD LVCMOS33 } [get_ports { bank_b69 }]; # B69, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN T3   IOSTANDARD LVCMOS33 } [get_ports { bank_b70 }]; # B70, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN L4   IOSTANDARD LVCMOS33 } [get_ports { bank_b71 }]; # B71, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN T4   IOSTANDARD LVCMOS33 } [get_ports { bank_b72 }]; # B72, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN L5   IOSTANDARD LVCMOS33 } [get_ports { bank_b75 }]; # B75, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN N4   IOSTANDARD LVCMOS33 } [get_ports { bank_b76 }]; # B76, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN P5   IOSTANDARD LVCMOS33 } [get_ports { bank_b77 }]; # B77, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN M5   IOSTANDARD LVCMOS33 } [get_ports { bank_b78 }]; # B78, Bank 34 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
