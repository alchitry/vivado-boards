## Master XDC constraint file for the Alchitry Pt V2 200T (xc7a200tfbg484-2)
##
## To use in a Vivado project:
##   1. Add this file to your project constraints.
##   2. Uncomment the lines for the signals used in your top-level module.
##   3. Rename the port names in [get_ports { ... }] to match your design.
##
## Note: DDR3L SDRAM (Bank 15, 1.35V) pins are managed by the Vivado MIG IP
##       (see boards/Alchitry/pt-v2-200t/1.0/mig.prj).

## Configuration / Bitstream settings
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 66 [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]
set_property BITSTREAM.CONFIG.SPI_32BIT_ADDR NO [current_design]
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property BITSTREAM.CONFIG.SPI_FALL_EDGE YES [current_design]

## 100 MHz System Clock
# set_property -dict { PACKAGE_PIN W19  IOSTANDARD LVCMOS33 } [get_ports { clk }]; # Bank 14
# create_clock -add -name sys_clk_pin -period 10.000 -waveform {0 5} [get_ports { clk }];

## Reset Button (Active Low)
# set_property -dict { PACKAGE_PIN N15  IOSTANDARD LVCMOS33 } [get_ports { rst_n }]; # Bank 14

## Onboard LEDs
# set_property -dict { PACKAGE_PIN P19  IOSTANDARD LVCMOS33 } [get_ports { led[0] }]; # LED0, Bank 14
# set_property -dict { PACKAGE_PIN P20  IOSTANDARD LVCMOS33 } [get_ports { led[1] }]; # LED1, Bank 14
# set_property -dict { PACKAGE_PIN T21  IOSTANDARD LVCMOS33 } [get_ports { led[2] }]; # LED2, Bank 14
# set_property -dict { PACKAGE_PIN R19  IOSTANDARD LVCMOS33 } [get_ports { led[3] }]; # LED3, Bank 14
# set_property -dict { PACKAGE_PIN V22  IOSTANDARD LVCMOS33 } [get_ports { led[4] }]; # LED4, Bank 14
# set_property -dict { PACKAGE_PIN U21  IOSTANDARD LVCMOS33 } [get_ports { led[5] }]; # LED5, Bank 14
# set_property -dict { PACKAGE_PIN T20  IOSTANDARD LVCMOS33 } [get_ports { led[6] }]; # LED6, Bank 14
# set_property -dict { PACKAGE_PIN W20  IOSTANDARD LVCMOS33 } [get_ports { led[7] }]; # LED7, Bank 14

## USB-UART Bridge
# set_property -dict { PACKAGE_PIN AA20 IOSTANDARD LVCMOS33 } [get_ports { usb_rx }]; # FTDI -> FPGA, Bank 14
# set_property -dict { PACKAGE_PIN AA21 IOSTANDARD LVCMOS33 } [get_ports { usb_tx }]; # FPGA -> FTDI, Bank 14

## Additional Onboard FTDI USB FIFO Pins (Pt V2)
# set_property -dict { PACKAGE_PIN W21  IOSTANDARD LVCMOS33 } [get_ports { usb_d[2] }]; # USB_D2, Bank 14
# set_property -dict { PACKAGE_PIN W22  IOSTANDARD LVCMOS33 } [get_ports { usb_d[3] }]; # USB_D3, Bank 14
# set_property -dict { PACKAGE_PIN Y21  IOSTANDARD LVCMOS33 } [get_ports { usb_d[4] }]; # USB_D4, Bank 14
# set_property -dict { PACKAGE_PIN Y22  IOSTANDARD LVCMOS33 } [get_ports { usb_d[5] }]; # USB_D5, Bank 14
# set_property -dict { PACKAGE_PIN F15  IOSTANDARD LVCMOS33 } [get_ports { usb_d[6] }]; # USB_D6, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN U7   IOSTANDARD LVCMOS33 } [get_ports { usb_d[7] }]; # USB_D7, Bank 34
# set_property -dict { PACKAGE_PIN F21  IOSTANDARD LVCMOS33 } [get_ports { usb_rxf }]; # USB_RXF, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN T3   IOSTANDARD LVCMOS33 } [get_ports { usb_txe }]; # USB_TXE, Bank 34
# set_property -dict { PACKAGE_PIN T16  IOSTANDARD LVCMOS33 } [get_ports { usb_rd }]; # USB_RD, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN U16  IOSTANDARD LVCMOS33 } [get_ports { usb_wr }]; # USB_WR, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN Y17  IOSTANDARD LVCMOS33 } [get_ports { usb_siwui }]; # USB_SIWUI, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))

## Onboard SPI Flash (CCLK is a dedicated configuration pin; drive via STARTUPE2)
# set_property -dict { PACKAGE_PIN P22  IOSTANDARD LVCMOS33 } [get_ports { spi_d[0] }]; # SPI_D0, Bank 14
# set_property -dict { PACKAGE_PIN R22  IOSTANDARD LVCMOS33 } [get_ports { spi_d[1] }]; # SPI_D1, Bank 14
# set_property -dict { PACKAGE_PIN P21  IOSTANDARD LVCMOS33 } [get_ports { spi_d[2] }]; # SPI_D2, Bank 14
# set_property -dict { PACKAGE_PIN R21  IOSTANDARD LVCMOS33 } [get_ports { spi_d[3] }]; # SPI_D3, Bank 14
# set_property -dict { PACKAGE_PIN T19  IOSTANDARD LVCMOS33 } [get_ports { spi_ss }]; # SPI_SS, Bank 14

## XADC Dedicated Analog Input
# set_property PACKAGE_PIN L10  [get_ports { vp_in }]; # Bank 0
# set_property PACKAGE_PIN M9   [get_ports { vn_in }]; # Bank 0

## Top Bank A Header
# set_property -dict { PACKAGE_PIN AB22 IOSTANDARD LVCMOS33 } [get_ports { top_a3 }]; # A3, Bank 14
# set_property -dict { PACKAGE_PIN AB18 IOSTANDARD LVCMOS33 } [get_ports { top_a4 }]; # A4, Bank 14
# set_property -dict { PACKAGE_PIN AB21 IOSTANDARD LVCMOS33 } [get_ports { top_a5 }]; # A5, Bank 14
# set_property -dict { PACKAGE_PIN AA18 IOSTANDARD LVCMOS33 } [get_ports { top_a6 }]; # A6, Bank 14
# set_property -dict { PACKAGE_PIN E3   IOSTANDARD LVCMOS33 } [get_ports { top_a9 }]; # A9, Bank 35
# set_property -dict { PACKAGE_PIN N2   IOSTANDARD LVCMOS33 } [get_ports { top_a10 }]; # A10, Bank 35
# set_property -dict { PACKAGE_PIN F3   IOSTANDARD LVCMOS33 } [get_ports { top_a11 }]; # A11, Bank 35
# set_property -dict { PACKAGE_PIN P2   IOSTANDARD LVCMOS33 } [get_ports { top_a12 }]; # A12, Bank 35
# set_property -dict { PACKAGE_PIN M2   IOSTANDARD LVCMOS33 } [get_ports { top_a15 }]; # A15, Bank 35
# set_property -dict { PACKAGE_PIN L1   IOSTANDARD LVCMOS33 } [get_ports { top_a16 }]; # A16, Bank 35
# set_property -dict { PACKAGE_PIN M3   IOSTANDARD LVCMOS33 } [get_ports { top_a17 }]; # A17, Bank 35
# set_property -dict { PACKAGE_PIN M1   IOSTANDARD LVCMOS33 } [get_ports { top_a18 }]; # A18, Bank 35
# set_property -dict { PACKAGE_PIN J6   IOSTANDARD LVCMOS33 } [get_ports { top_a21 }]; # A21, Bank 35
# set_property -dict { PACKAGE_PIN D2   IOSTANDARD LVCMOS33 } [get_ports { top_a22 }]; # A22, Bank 35
# set_property -dict { PACKAGE_PIN K6   IOSTANDARD LVCMOS33 } [get_ports { top_a23 }]; # A23, Bank 35
# set_property -dict { PACKAGE_PIN E2   IOSTANDARD LVCMOS33 } [get_ports { top_a24 }]; # A24, Bank 35
# set_property -dict { PACKAGE_PIN M5   IOSTANDARD LVCMOS33 } [get_ports { top_a27 }]; # A27, Bank 35
# set_property -dict { PACKAGE_PIN L4   IOSTANDARD LVCMOS33 } [get_ports { top_a28 }]; # A28, Bank 35
# set_property -dict { PACKAGE_PIN M6   IOSTANDARD LVCMOS33 } [get_ports { top_a29 }]; # A29, Bank 35
# set_property -dict { PACKAGE_PIN L5   IOSTANDARD LVCMOS33 } [get_ports { top_a30 }]; # A30, Bank 35
# set_property -dict { PACKAGE_PIN P4   IOSTANDARD LVCMOS33 } [get_ports { top_a33 }]; # A33, Bank 35
# set_property -dict { PACKAGE_PIN N5   IOSTANDARD LVCMOS33 } [get_ports { top_a34 }]; # A34, Bank 35
# set_property -dict { PACKAGE_PIN P5   IOSTANDARD LVCMOS33 } [get_ports { top_a35 }]; # A35, Bank 35
# set_property -dict { PACKAGE_PIN P6   IOSTANDARD LVCMOS33 } [get_ports { top_a36 }]; # A36, Bank 35
# set_property -dict { PACKAGE_PIN G4   IOSTANDARD LVCMOS33 } [get_ports { top_a39 }]; # A39, Bank 35
# set_property -dict { PACKAGE_PIN G3   IOSTANDARD LVCMOS33 } [get_ports { top_a40 }]; # A40, Bank 35
# set_property -dict { PACKAGE_PIN H4   IOSTANDARD LVCMOS33 } [get_ports { top_a41 }]; # A41, Bank 35
# set_property -dict { PACKAGE_PIN H3   IOSTANDARD LVCMOS33 } [get_ports { top_a42 }]; # A42, Bank 35
# set_property -dict { PACKAGE_PIN J4   IOSTANDARD LVCMOS33 } [get_ports { top_a45 }]; # A45, Bank 35
# set_property -dict { PACKAGE_PIN K3   IOSTANDARD LVCMOS33 } [get_ports { top_a46 }]; # A46, Bank 35
# set_property -dict { PACKAGE_PIN K4   IOSTANDARD LVCMOS33 } [get_ports { top_a47 }]; # A47, Bank 35
# set_property -dict { PACKAGE_PIN L3   IOSTANDARD LVCMOS33 } [get_ports { top_a48 }]; # A48, Bank 35
# set_property -dict { PACKAGE_PIN P1   IOSTANDARD LVCMOS33 } [get_ports { top_a51 }]; # A51, Bank 35
# set_property -dict { PACKAGE_PIN N3   IOSTANDARD LVCMOS33 } [get_ports { top_a52 }]; # A52, Bank 35
# set_property -dict { PACKAGE_PIN R1   IOSTANDARD LVCMOS33 } [get_ports { top_a53 }]; # A53, Bank 35
# set_property -dict { PACKAGE_PIN N4   IOSTANDARD LVCMOS33 } [get_ports { top_a54 }]; # A54, Bank 35
# set_property -dict { PACKAGE_PIN B2   IOSTANDARD LVCMOS33 } [get_ports { top_a57 }]; # A57, Bank 35
# set_property -dict { PACKAGE_PIN A1   IOSTANDARD LVCMOS33 } [get_ports { top_a58 }]; # A58, Bank 35
# set_property -dict { PACKAGE_PIN C2   IOSTANDARD LVCMOS33 } [get_ports { top_a59 }]; # A59, Bank 35
# set_property -dict { PACKAGE_PIN B1   IOSTANDARD LVCMOS33 } [get_ports { top_a60 }]; # A60, Bank 35
# set_property -dict { PACKAGE_PIN F1   IOSTANDARD LVCMOS33 } [get_ports { top_a63 }]; # A63, Bank 35
# set_property -dict { PACKAGE_PIN D1   IOSTANDARD LVCMOS33 } [get_ports { top_a64 }]; # A64, Bank 35
# set_property -dict { PACKAGE_PIN G1   IOSTANDARD LVCMOS33 } [get_ports { top_a65 }]; # A65, Bank 35
# set_property -dict { PACKAGE_PIN E1   IOSTANDARD LVCMOS33 } [get_ports { top_a66 }]; # A66, Bank 35
# set_property -dict { PACKAGE_PIN H5   IOSTANDARD LVCMOS33 } [get_ports { top_a69 }]; # A69, Bank 35
# set_property -dict { PACKAGE_PIN G2   IOSTANDARD LVCMOS33 } [get_ports { top_a70 }]; # A70, Bank 35
# set_property -dict { PACKAGE_PIN J5   IOSTANDARD LVCMOS33 } [get_ports { top_a71 }]; # A71, Bank 35
# set_property -dict { PACKAGE_PIN H2   IOSTANDARD LVCMOS33 } [get_ports { top_a72 }]; # A72, Bank 35
# set_property -dict { PACKAGE_PIN J1   IOSTANDARD LVCMOS33 } [get_ports { top_a75 }]; # A75, Bank 35
# set_property -dict { PACKAGE_PIN J2   IOSTANDARD LVCMOS33 } [get_ports { top_a76 }]; # A76, Bank 35
# set_property -dict { PACKAGE_PIN K1   IOSTANDARD LVCMOS33 } [get_ports { top_a77 }]; # A77, Bank 35
# set_property -dict { PACKAGE_PIN K2   IOSTANDARD LVCMOS33 } [get_ports { top_a78 }]; # A78, Bank 35

## Top Bank B Header
# set_property -dict { PACKAGE_PIN R14  IOSTANDARD LVCMOS33 } [get_ports { top_b3 }]; # B3, Bank 14
# set_property -dict { PACKAGE_PIN R16  IOSTANDARD LVCMOS33 } [get_ports { top_b4 }]; # B4, Bank 14
# set_property -dict { PACKAGE_PIN P14  IOSTANDARD LVCMOS33 } [get_ports { top_b5 }]; # B5, Bank 14
# set_property -dict { PACKAGE_PIN P15  IOSTANDARD LVCMOS33 } [get_ports { top_b6 }]; # B6, Bank 14
# set_property -dict { PACKAGE_PIN R17  IOSTANDARD LVCMOS33 } [get_ports { top_b9 }]; # B9, Bank 14
# set_property -dict { PACKAGE_PIN P17  IOSTANDARD LVCMOS33 } [get_ports { top_b10 }]; # B10, Bank 14
# set_property -dict { PACKAGE_PIN P16  IOSTANDARD LVCMOS33 } [get_ports { top_b11 }]; # B11, Bank 14
# set_property -dict { PACKAGE_PIN N17  IOSTANDARD LVCMOS33 } [get_ports { top_b12 }]; # B12, Bank 14
# set_property -dict { PACKAGE_PIN W17  IOSTANDARD LVCMOS33 } [get_ports { top_b15 }]; # B15, Bank 14
# set_property -dict { PACKAGE_PIN T18  IOSTANDARD LVCMOS33 } [get_ports { top_b16 }]; # B16, Bank 14
# set_property -dict { PACKAGE_PIN V17  IOSTANDARD LVCMOS33 } [get_ports { top_b17 }]; # B17, Bank 14
# set_property -dict { PACKAGE_PIN R18  IOSTANDARD LVCMOS33 } [get_ports { top_b18 }]; # B18, Bank 14
# set_property -dict { PACKAGE_PIN AB20 IOSTANDARD LVCMOS33 } [get_ports { top_b21 }]; # B21, Bank 14
# set_property -dict { PACKAGE_PIN V19  IOSTANDARD LVCMOS33 } [get_ports { top_b22 }]; # B22, Bank 14
# set_property -dict { PACKAGE_PIN AA19 IOSTANDARD LVCMOS33 } [get_ports { top_b23 }]; # B23, Bank 14
# set_property -dict { PACKAGE_PIN V18  IOSTANDARD LVCMOS33 } [get_ports { top_b24 }]; # B24, Bank 14
# set_property -dict { PACKAGE_PIN Y19  IOSTANDARD LVCMOS33 } [get_ports { top_b27 }]; # B27, Bank 14
# set_property -dict { PACKAGE_PIN V20  IOSTANDARD LVCMOS33 } [get_ports { top_b28 }]; # B28, Bank 14
# set_property -dict { PACKAGE_PIN Y18  IOSTANDARD LVCMOS33 } [get_ports { top_b29 }]; # B29, Bank 14
# set_property -dict { PACKAGE_PIN U20  IOSTANDARD LVCMOS33 } [get_ports { top_b30 }]; # B30, Bank 14
# set_property -dict { PACKAGE_PIN AB10 IOSTANDARD LVCMOS33 } [get_ports { top_b33 }]; # B33, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN AB15 IOSTANDARD LVCMOS33 } [get_ports { top_b34 }]; # B34, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN AA9  IOSTANDARD LVCMOS33 } [get_ports { top_b35 }]; # B35, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN AA15 IOSTANDARD LVCMOS33 } [get_ports { top_b36 }]; # B36, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN W12  IOSTANDARD LVCMOS33 } [get_ports { top_b39 }]; # B39, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN Y12  IOSTANDARD LVCMOS33 } [get_ports { top_b40 }]; # B40, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN W11  IOSTANDARD LVCMOS33 } [get_ports { top_b41 }]; # B41, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN Y11  IOSTANDARD LVCMOS33 } [get_ports { top_b42 }]; # B42, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN V14  IOSTANDARD LVCMOS33 } [get_ports { top_b45 }]; # B45, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN V15  IOSTANDARD LVCMOS33 } [get_ports { top_b46 }]; # B46, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN V13  IOSTANDARD LVCMOS33 } [get_ports { top_b47 }]; # B47, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN U15  IOSTANDARD LVCMOS33 } [get_ports { top_b48 }]; # B48, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN W10  IOSTANDARD LVCMOS33 } [get_ports { top_b51 }]; # B51, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN AB17 IOSTANDARD LVCMOS33 } [get_ports { top_b52 }]; # B52, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN V10  IOSTANDARD LVCMOS33 } [get_ports { top_b53 }]; # B53, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN AB16 IOSTANDARD LVCMOS33 } [get_ports { top_b54 }]; # B54, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN AB12 IOSTANDARD LVCMOS33 } [get_ports { top_b57 }]; # B57, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN AA16 IOSTANDARD LVCMOS33 } [get_ports { top_b58 }]; # B58, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN AB11 IOSTANDARD LVCMOS33 } [get_ports { top_b59 }]; # B59, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN Y16  IOSTANDARD LVCMOS33 } [get_ports { top_b60 }]; # B60, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN AA11 IOSTANDARD LVCMOS33 } [get_ports { top_b63 }]; # B63, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN T15  IOSTANDARD LVCMOS33 } [get_ports { top_b64 }]; # B64, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN AA10 IOSTANDARD LVCMOS33 } [get_ports { top_b65 }]; # B65, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN T14  IOSTANDARD LVCMOS33 } [get_ports { top_b66 }]; # B66, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN AB13 IOSTANDARD LVCMOS33 } [get_ports { top_b69 }]; # B69, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN Y14  IOSTANDARD LVCMOS33 } [get_ports { top_b70 }]; # B70, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN AA13 IOSTANDARD LVCMOS33 } [get_ports { top_b71 }]; # B71, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN W14  IOSTANDARD LVCMOS33 } [get_ports { top_b72 }]; # B72, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN AA14 IOSTANDARD LVCMOS33 } [get_ports { top_b75 }]; # B75, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN W16  IOSTANDARD LVCMOS33 } [get_ports { top_b76 }]; # B76, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN Y13  IOSTANDARD LVCMOS33 } [get_ports { top_b77 }]; # B77, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN W15  IOSTANDARD LVCMOS33 } [get_ports { top_b78 }]; # B78, Bank 13 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))

## Top Bank C Header
# set_property -dict { PACKAGE_PIN U18  IOSTANDARD LVCMOS33 } [get_ports { top_c29 }]; # C29, Bank 14
# set_property -dict { PACKAGE_PIN Y1   IOSTANDARD LVCMOS33 } [get_ports { top_c30 }]; # C30, Bank 34
# set_property -dict { PACKAGE_PIN U17  IOSTANDARD LVCMOS33 } [get_ports { top_c31 }]; # C31, Bank 14
# set_property -dict { PACKAGE_PIN W1   IOSTANDARD LVCMOS33 } [get_ports { top_c32 }]; # C32, Bank 34
# set_property -dict { PACKAGE_PIN V2   IOSTANDARD LVCMOS33 } [get_ports { top_c33 }]; # C33, Bank 34
# set_property -dict { PACKAGE_PIN N14  IOSTANDARD LVCMOS33 } [get_ports { top_c34 }]; # C34, Bank 14
# set_property -dict { PACKAGE_PIN U2   IOSTANDARD LVCMOS33 } [get_ports { top_c35 }]; # C35, Bank 34
# set_property -dict { PACKAGE_PIN N13  IOSTANDARD LVCMOS33 } [get_ports { top_c36 }]; # C36, Bank 14

## Bottom Bank A Header
# set_property -dict { PACKAGE_PIN AB1  IOSTANDARD LVCMOS33 } [get_ports { bot_a3 }]; # A3, Bank 34
# set_property -dict { PACKAGE_PIN AA3  IOSTANDARD LVCMOS33 } [get_ports { bot_a4 }]; # A4, Bank 34
# set_property -dict { PACKAGE_PIN AA1  IOSTANDARD LVCMOS33 } [get_ports { bot_a5 }]; # A5, Bank 34
# set_property -dict { PACKAGE_PIN Y3   IOSTANDARD LVCMOS33 } [get_ports { bot_a6 }]; # A6, Bank 34
# set_property -dict { PACKAGE_PIN D16  IOSTANDARD LVCMOS33 } [get_ports { bot_a9 }]; # A9, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN A16  IOSTANDARD LVCMOS33 } [get_ports { bot_a10 }]; # A10, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN E16  IOSTANDARD LVCMOS33 } [get_ports { bot_a11 }]; # A11, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN A15  IOSTANDARD LVCMOS33 } [get_ports { bot_a12 }]; # A12, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN A19  IOSTANDARD LVCMOS33 } [get_ports { bot_a15 }]; # A15, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN A21  IOSTANDARD LVCMOS33 } [get_ports { bot_a16 }]; # A16, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN A18  IOSTANDARD LVCMOS33 } [get_ports { bot_a17 }]; # A17, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN B21  IOSTANDARD LVCMOS33 } [get_ports { bot_a18 }]; # A18, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN C20  IOSTANDARD LVCMOS33 } [get_ports { bot_a21 }]; # A21, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN D21  IOSTANDARD LVCMOS33 } [get_ports { bot_a22 }]; # A22, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN D20  IOSTANDARD LVCMOS33 } [get_ports { bot_a23 }]; # A23, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN E21  IOSTANDARD LVCMOS33 } [get_ports { bot_a24 }]; # A24, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN B22  IOSTANDARD LVCMOS33 } [get_ports { bot_a27 }]; # A27, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN D22  IOSTANDARD LVCMOS33 } [get_ports { bot_a28 }]; # A28, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN C22  IOSTANDARD LVCMOS33 } [get_ports { bot_a29 }]; # A29, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN E22  IOSTANDARD LVCMOS33 } [get_ports { bot_a30 }]; # A30, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN B13  IOSTANDARD LVCMOS33 } [get_ports { bot_a33 }]; # A33, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN A14  IOSTANDARD LVCMOS33 } [get_ports { bot_a34 }]; # A34, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN C13  IOSTANDARD LVCMOS33 } [get_ports { bot_a35 }]; # A35, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN A13  IOSTANDARD LVCMOS33 } [get_ports { bot_a36 }]; # A36, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN C17  IOSTANDARD LVCMOS33 } [get_ports { bot_a39 }]; # A39, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN B18  IOSTANDARD LVCMOS33 } [get_ports { bot_a40 }]; # A40, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN D17  IOSTANDARD LVCMOS33 } [get_ports { bot_a41 }]; # A41, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN B17  IOSTANDARD LVCMOS33 } [get_ports { bot_a42 }]; # A42, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN C19  IOSTANDARD LVCMOS33 } [get_ports { bot_a45 }]; # A45, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN D19  IOSTANDARD LVCMOS33 } [get_ports { bot_a46 }]; # A46, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN C18  IOSTANDARD LVCMOS33 } [get_ports { bot_a47 }]; # A47, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN E19  IOSTANDARD LVCMOS33 } [get_ports { bot_a48 }]; # A48, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN F14  IOSTANDARD LVCMOS33 } [get_ports { bot_a51 }]; # A51, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN B16  IOSTANDARD LVCMOS33 } [get_ports { bot_a52 }]; # A52, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN F13  IOSTANDARD LVCMOS33 } [get_ports { bot_a53 }]; # A53, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN B15  IOSTANDARD LVCMOS33 } [get_ports { bot_a54 }]; # A54, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN E17  IOSTANDARD LVCMOS33 } [get_ports { bot_a57 }]; # A57, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN F20  IOSTANDARD LVCMOS33 } [get_ports { bot_a58 }]; # A58, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN F16  IOSTANDARD LVCMOS33 } [get_ports { bot_a59 }]; # A59, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN F19  IOSTANDARD LVCMOS33 } [get_ports { bot_a60 }]; # A60, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN E18  IOSTANDARD LVCMOS33 } [get_ports { bot_a63 }]; # A63, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN A20  IOSTANDARD LVCMOS33 } [get_ports { bot_a64 }]; # A64, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN F18  IOSTANDARD LVCMOS33 } [get_ports { bot_a65 }]; # A65, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN B20  IOSTANDARD LVCMOS33 } [get_ports { bot_a66 }]; # A66, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN G22  IOSTANDARD LVCMOS33 } [get_ports { bot_a69 }]; # A69, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN C15  IOSTANDARD LVCMOS33 } [get_ports { bot_a70 }]; # A70, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN G21  IOSTANDARD LVCMOS33 } [get_ports { bot_a71 }]; # A71, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN C14  IOSTANDARD LVCMOS33 } [get_ports { bot_a72 }]; # A72, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN D15  IOSTANDARD LVCMOS33 } [get_ports { bot_a75 }]; # A75, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN E14  IOSTANDARD LVCMOS33 } [get_ports { bot_a76 }]; # A76, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN D14  IOSTANDARD LVCMOS33 } [get_ports { bot_a77 }]; # A77, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))
# set_property -dict { PACKAGE_PIN E13  IOSTANDARD LVCMOS33 } [get_ports { bot_a78 }]; # A78, Bank 16 (VCCO: 3.3V, 2.5V, or 1.8V (default 3.3V))

## Bottom Bank B Header
# set_property -dict { PACKAGE_PIN Y2   IOSTANDARD LVCMOS33 } [get_ports { bot_b3 }]; # B3, Bank 34
# set_property -dict { PACKAGE_PIN AB6  IOSTANDARD LVCMOS33 } [get_ports { bot_b4 }]; # B4, Bank 34
# set_property -dict { PACKAGE_PIN W2   IOSTANDARD LVCMOS33 } [get_ports { bot_b5 }]; # B5, Bank 34
# set_property -dict { PACKAGE_PIN AB7  IOSTANDARD LVCMOS33 } [get_ports { bot_b6 }]; # B6, Bank 34
# set_property -dict { PACKAGE_PIN Y7   IOSTANDARD LVCMOS33 } [get_ports { bot_b9 }]; # B9, Bank 34
# set_property -dict { PACKAGE_PIN AB8  IOSTANDARD LVCMOS33 } [get_ports { bot_b10 }]; # B10, Bank 34
# set_property -dict { PACKAGE_PIN Y8   IOSTANDARD LVCMOS33 } [get_ports { bot_b11 }]; # B11, Bank 34
# set_property -dict { PACKAGE_PIN AA8  IOSTANDARD LVCMOS33 } [get_ports { bot_b12 }]; # B12, Bank 34
# set_property -dict { PACKAGE_PIN AA6  IOSTANDARD LVCMOS33 } [get_ports { bot_b15 }]; # B15, Bank 34
# set_property -dict { PACKAGE_PIN AB5  IOSTANDARD LVCMOS33 } [get_ports { bot_b16 }]; # B16, Bank 34
# set_property -dict { PACKAGE_PIN Y6   IOSTANDARD LVCMOS33 } [get_ports { bot_b17 }]; # B17, Bank 34
# set_property -dict { PACKAGE_PIN AA5  IOSTANDARD LVCMOS33 } [get_ports { bot_b18 }]; # B18, Bank 34
# set_property -dict { PACKAGE_PIN AB2  IOSTANDARD LVCMOS33 } [get_ports { bot_b21 }]; # B21, Bank 34
# set_property -dict { PACKAGE_PIN Y9   IOSTANDARD LVCMOS33 } [get_ports { bot_b22 }]; # B22, Bank 34
# set_property -dict { PACKAGE_PIN AB3  IOSTANDARD LVCMOS33 } [get_ports { bot_b23 }]; # B23, Bank 34
# set_property -dict { PACKAGE_PIN W9   IOSTANDARD LVCMOS33 } [get_ports { bot_b24 }]; # B24, Bank 34
# set_property -dict { PACKAGE_PIN T6   IOSTANDARD LVCMOS33 } [get_ports { bot_b27 }]; # B27, Bank 34
# set_property -dict { PACKAGE_PIN W7   IOSTANDARD LVCMOS33 } [get_ports { bot_b28 }]; # B28, Bank 34
# set_property -dict { PACKAGE_PIN R6   IOSTANDARD LVCMOS33 } [get_ports { bot_b29 }]; # B29, Bank 34
# set_property -dict { PACKAGE_PIN V7   IOSTANDARD LVCMOS33 } [get_ports { bot_b30 }]; # B30, Bank 34
# set_property -dict { PACKAGE_PIN V5   IOSTANDARD LVCMOS33 } [get_ports { bot_b33 }]; # B33, Bank 34
# set_property -dict { PACKAGE_PIN V8   IOSTANDARD LVCMOS33 } [get_ports { bot_b34 }]; # B34, Bank 34
# set_property -dict { PACKAGE_PIN U6   IOSTANDARD LVCMOS33 } [get_ports { bot_b35 }]; # B35, Bank 34
# set_property -dict { PACKAGE_PIN V9   IOSTANDARD LVCMOS33 } [get_ports { bot_b36 }]; # B36, Bank 34
# set_property -dict { PACKAGE_PIN W4   IOSTANDARD LVCMOS33 } [get_ports { bot_b39 }]; # B39, Bank 34
# set_property -dict { PACKAGE_PIN AA4  IOSTANDARD LVCMOS33 } [get_ports { bot_b40 }]; # B40, Bank 34
# set_property -dict { PACKAGE_PIN V4   IOSTANDARD LVCMOS33 } [get_ports { bot_b41 }]; # B41, Bank 34
# set_property -dict { PACKAGE_PIN Y4   IOSTANDARD LVCMOS33 } [get_ports { bot_b42 }]; # B42, Bank 34
# set_property -dict { PACKAGE_PIN T4   IOSTANDARD LVCMOS33 } [get_ports { bot_b45 }]; # B45, Bank 34
# set_property -dict { PACKAGE_PIN U5   IOSTANDARD LVCMOS33 } [get_ports { bot_b46 }]; # B46, Bank 34
# set_property -dict { PACKAGE_PIN R4   IOSTANDARD LVCMOS33 } [get_ports { bot_b47 }]; # B47, Bank 34
# set_property -dict { PACKAGE_PIN T5   IOSTANDARD LVCMOS33 } [get_ports { bot_b48 }]; # B48, Bank 34
# set_property PACKAGE_PIN E10  [get_ports { bot_b51 }]; # B51, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN E6   [get_ports { bot_b52 }]; # B52, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN F10  [get_ports { bot_b53 }]; # B53, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN F6   [get_ports { bot_b54 }]; # B54, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN C7   [get_ports { bot_b57 }]; # B57, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN C11  [get_ports { bot_b58 }]; # B58, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN D7   [get_ports { bot_b59 }]; # B59, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN D11  [get_ports { bot_b60 }]; # B60, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN A6   [get_ports { bot_b63 }]; # B63, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN A10  [get_ports { bot_b64 }]; # B64, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN B6   [get_ports { bot_b65 }]; # B65, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN B10  [get_ports { bot_b66 }]; # B66, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN C5   [get_ports { bot_b69 }]; # B69, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN C9   [get_ports { bot_b70 }]; # B70, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN D5   [get_ports { bot_b71 }]; # B71, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN D9   [get_ports { bot_b72 }]; # B72, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN A4   [get_ports { bot_b75 }]; # B75, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN A8   [get_ports { bot_b76 }]; # B76, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN B4   [get_ports { bot_b77 }]; # B77, Bank 116 (GTP transceiver)
# set_property PACKAGE_PIN B8   [get_ports { bot_b78 }]; # B78, Bank 116 (GTP transceiver)

## Bottom Bank C Header
# set_property -dict { PACKAGE_PIN U1   IOSTANDARD LVCMOS33 } [get_ports { bot_c29 }]; # C29, Bank 34
# set_property -dict { PACKAGE_PIN W5   IOSTANDARD LVCMOS33 } [get_ports { bot_c30 }]; # C30, Bank 34
# set_property -dict { PACKAGE_PIN T1   IOSTANDARD LVCMOS33 } [get_ports { bot_c31 }]; # C31, Bank 34
# set_property -dict { PACKAGE_PIN W6   IOSTANDARD LVCMOS33 } [get_ports { bot_c32 }]; # C32, Bank 34
# set_property -dict { PACKAGE_PIN R2   IOSTANDARD LVCMOS33 } [get_ports { bot_c33 }]; # C33, Bank 34
# set_property -dict { PACKAGE_PIN V3   IOSTANDARD LVCMOS33 } [get_ports { bot_c34 }]; # C34, Bank 34
# set_property -dict { PACKAGE_PIN R3   IOSTANDARD LVCMOS33 } [get_ports { bot_c35 }]; # C35, Bank 34
# set_property -dict { PACKAGE_PIN U3   IOSTANDARD LVCMOS33 } [get_ports { bot_c36 }]; # C36, Bank 34
