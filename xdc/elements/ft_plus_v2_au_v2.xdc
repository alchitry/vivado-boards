## Alchitry Ft+ V2 Element XDC Constraints for Alchitry Au V2 (35T / 50T)
## Generated from Alchitry Labs element pinout definitions.
## Uncomment the signals you use or include this file alongside your board XDC.

# set_property -dict { PACKAGE_PIN D4   IOSTANDARD LVCMOS33 } [get_ports { ft_clk }]; # A41, Bank 35
# create_clock -add -name ft_clk_pin -period 10.000 [get_ports { ft_clk }];
# set_property -dict { PACKAGE_PIN N6   IOSTANDARD LVCMOS33 } [get_ports { ft_wakeup }]; # A3, Bank 14
# set_property -dict { PACKAGE_PIN M6   IOSTANDARD LVCMOS33 } [get_ports { ft_reset }]; # A5, Bank 14
# set_property -dict { PACKAGE_PIN L2   IOSTANDARD LVCMOS33 } [get_ports { ft_rxf }]; # A10, Bank 35
# set_property -dict { PACKAGE_PIN L3   IOSTANDARD LVCMOS33 } [get_ports { ft_txe }]; # A12, Bank 35
# set_property -dict { PACKAGE_PIN P9   IOSTANDARD LVCMOS33 } [get_ports { ft_oe }]; # A4, Bank 14
# set_property -dict { PACKAGE_PIN N9   IOSTANDARD LVCMOS33 } [get_ports { ft_rd }]; # A6, Bank 14
# set_property -dict { PACKAGE_PIN J1   IOSTANDARD LVCMOS33 } [get_ports { ft_wr }]; # A9, Bank 35
# set_property -dict { PACKAGE_PIN H1   IOSTANDARD LVCMOS33 } [get_ports { ft_be[0] }]; # A15, Bank 35
# set_property -dict { PACKAGE_PIN K3   IOSTANDARD LVCMOS33 } [get_ports { ft_be[1] }]; # A18, Bank 35
# set_property -dict { PACKAGE_PIN K2   IOSTANDARD LVCMOS33 } [get_ports { ft_be[2] }]; # A16, Bank 35
# set_property -dict { PACKAGE_PIN K1   IOSTANDARD LVCMOS33 } [get_ports { ft_be[3] }]; # A11, Bank 35
# set_property -dict { PACKAGE_PIN T8   IOSTANDARD LVCMOS33 } [get_ports { ft_data[0] }]; # B3, Bank 14
# set_property -dict { PACKAGE_PIN T7   IOSTANDARD LVCMOS33 } [get_ports { ft_data[1] }]; # B5, Bank 14
# set_property -dict { PACKAGE_PIN T10  IOSTANDARD LVCMOS33 } [get_ports { ft_data[2] }]; # B4, Bank 14
# set_property -dict { PACKAGE_PIN T9   IOSTANDARD LVCMOS33 } [get_ports { ft_data[3] }]; # B6, Bank 14
# set_property -dict { PACKAGE_PIN T5   IOSTANDARD LVCMOS33 } [get_ports { ft_data[4] }]; # B9, Bank 14
# set_property -dict { PACKAGE_PIN R5   IOSTANDARD LVCMOS33 } [get_ports { ft_data[5] }]; # B11, Bank 14
# set_property -dict { PACKAGE_PIN T12  IOSTANDARD LVCMOS33 } [get_ports { ft_data[6] }]; # B10, Bank 14
# set_property -dict { PACKAGE_PIN R12  IOSTANDARD LVCMOS33 } [get_ports { ft_data[7] }]; # B12, Bank 14
# set_property -dict { PACKAGE_PIN R7   IOSTANDARD LVCMOS33 } [get_ports { ft_data[8] }]; # B15, Bank 14
# set_property -dict { PACKAGE_PIN R6   IOSTANDARD LVCMOS33 } [get_ports { ft_data[9] }]; # B17, Bank 14
# set_property -dict { PACKAGE_PIN T13  IOSTANDARD LVCMOS33 } [get_ports { ft_data[10] }]; # B16, Bank 14
# set_property -dict { PACKAGE_PIN R13  IOSTANDARD LVCMOS33 } [get_ports { ft_data[11] }]; # B18, Bank 14
# set_property -dict { PACKAGE_PIN R8   IOSTANDARD LVCMOS33 } [get_ports { ft_data[12] }]; # B21, Bank 14
# set_property -dict { PACKAGE_PIN P8   IOSTANDARD LVCMOS33 } [get_ports { ft_data[13] }]; # B23, Bank 14
# set_property -dict { PACKAGE_PIN T15  IOSTANDARD LVCMOS33 } [get_ports { ft_data[14] }]; # B22, Bank 14
# set_property -dict { PACKAGE_PIN T14  IOSTANDARD LVCMOS33 } [get_ports { ft_data[15] }]; # B24, Bank 14
# set_property -dict { PACKAGE_PIN C4   IOSTANDARD LVCMOS33 } [get_ports { ft_data[16] }]; # A39, Bank 35
# set_property -dict { PACKAGE_PIN E3   IOSTANDARD LVCMOS33 } [get_ports { ft_data[17] }]; # A42, Bank 35
# set_property -dict { PACKAGE_PIN D3   IOSTANDARD LVCMOS33 } [get_ports { ft_data[18] }]; # A40, Bank 35
# set_property -dict { PACKAGE_PIN G2   IOSTANDARD LVCMOS33 } [get_ports { ft_data[19] }]; # A35, Bank 35
# set_property -dict { PACKAGE_PIN G1   IOSTANDARD LVCMOS33 } [get_ports { ft_data[20] }]; # A33, Bank 35
# set_property -dict { PACKAGE_PIN J5   IOSTANDARD LVCMOS33 } [get_ports { ft_data[21] }]; # A36, Bank 35
# set_property -dict { PACKAGE_PIN J4   IOSTANDARD LVCMOS33 } [get_ports { ft_data[22] }]; # A34, Bank 35
# set_property -dict { PACKAGE_PIN G5   IOSTANDARD LVCMOS33 } [get_ports { ft_data[23] }]; # A29, Bank 35
# set_property -dict { PACKAGE_PIN G4   IOSTANDARD LVCMOS33 } [get_ports { ft_data[24] }]; # A27, Bank 35
# set_property -dict { PACKAGE_PIN H5   IOSTANDARD LVCMOS33 } [get_ports { ft_data[25] }]; # A30, Bank 35
# set_property -dict { PACKAGE_PIN H4   IOSTANDARD LVCMOS33 } [get_ports { ft_data[26] }]; # A28, Bank 35
# set_property -dict { PACKAGE_PIN F2   IOSTANDARD LVCMOS33 } [get_ports { ft_data[27] }]; # A23, Bank 35
# set_property -dict { PACKAGE_PIN E1   IOSTANDARD LVCMOS33 } [get_ports { ft_data[28] }]; # A21, Bank 35
# set_property -dict { PACKAGE_PIN J3   IOSTANDARD LVCMOS33 } [get_ports { ft_data[29] }]; # A24, Bank 35
# set_property -dict { PACKAGE_PIN H3   IOSTANDARD LVCMOS33 } [get_ports { ft_data[30] }]; # A22, Bank 35
# set_property -dict { PACKAGE_PIN H2   IOSTANDARD LVCMOS33 } [get_ports { ft_data[31] }]; # A17, Bank 35
