## Alchitry Ft V2 Element XDC Constraints for Alchitry Au V2 (35T / 50T)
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
# set_property -dict { PACKAGE_PIN K1   IOSTANDARD LVCMOS33 } [get_ports { ft_be[1] }]; # A11, Bank 35
# set_property -dict { PACKAGE_PIN C4   IOSTANDARD LVCMOS33 } [get_ports { ft_data[0] }]; # A39, Bank 35
# set_property -dict { PACKAGE_PIN G2   IOSTANDARD LVCMOS33 } [get_ports { ft_data[1] }]; # A35, Bank 35
# set_property -dict { PACKAGE_PIN G1   IOSTANDARD LVCMOS33 } [get_ports { ft_data[2] }]; # A33, Bank 35
# set_property -dict { PACKAGE_PIN J5   IOSTANDARD LVCMOS33 } [get_ports { ft_data[3] }]; # A36, Bank 35
# set_property -dict { PACKAGE_PIN J4   IOSTANDARD LVCMOS33 } [get_ports { ft_data[4] }]; # A34, Bank 35
# set_property -dict { PACKAGE_PIN G5   IOSTANDARD LVCMOS33 } [get_ports { ft_data[5] }]; # A29, Bank 35
# set_property -dict { PACKAGE_PIN G4   IOSTANDARD LVCMOS33 } [get_ports { ft_data[6] }]; # A27, Bank 35
# set_property -dict { PACKAGE_PIN H5   IOSTANDARD LVCMOS33 } [get_ports { ft_data[7] }]; # A30, Bank 35
# set_property -dict { PACKAGE_PIN H4   IOSTANDARD LVCMOS33 } [get_ports { ft_data[8] }]; # A28, Bank 35
# set_property -dict { PACKAGE_PIN F2   IOSTANDARD LVCMOS33 } [get_ports { ft_data[9] }]; # A23, Bank 35
# set_property -dict { PACKAGE_PIN E1   IOSTANDARD LVCMOS33 } [get_ports { ft_data[10] }]; # A21, Bank 35
# set_property -dict { PACKAGE_PIN J3   IOSTANDARD LVCMOS33 } [get_ports { ft_data[11] }]; # A24, Bank 35
# set_property -dict { PACKAGE_PIN H3   IOSTANDARD LVCMOS33 } [get_ports { ft_data[12] }]; # A22, Bank 35
# set_property -dict { PACKAGE_PIN H2   IOSTANDARD LVCMOS33 } [get_ports { ft_data[13] }]; # A17, Bank 35
# set_property -dict { PACKAGE_PIN K3   IOSTANDARD LVCMOS33 } [get_ports { ft_data[14] }]; # A18, Bank 35
# set_property -dict { PACKAGE_PIN K2   IOSTANDARD LVCMOS33 } [get_ports { ft_data[15] }]; # A16, Bank 35
