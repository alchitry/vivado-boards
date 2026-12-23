## Alchitry Ft V1 Element XDC Constraints for Alchitry Au / Au+
## Generated from Alchitry Labs element pinout definitions.
## Uncomment the signals you use or include this file alongside your board XDC.

# set_property -dict { PACKAGE_PIN F5   IOSTANDARD LVCMOS33 } [get_ports { ft_clk }]; # B33, Bank 35
# create_clock -add -name ft_clk_pin -period 10.000 [get_ports { ft_clk }];
# set_property -dict { PACKAGE_PIN N6   IOSTANDARD LVCMOS33 } [get_ports { ft_rxf }]; # A28, Bank 14
# set_property -dict { PACKAGE_PIN M6   IOSTANDARD LVCMOS33 } [get_ports { ft_txe }]; # A27, Bank 14
# set_property -dict { PACKAGE_PIN B7   IOSTANDARD LVCMOS33 } [get_ports { ft_data[0] }]; # B24, Bank 35
# set_property -dict { PACKAGE_PIN A7   IOSTANDARD LVCMOS33 } [get_ports { ft_data[1] }]; # B23, Bank 35
# set_property -dict { PACKAGE_PIN B6   IOSTANDARD LVCMOS33 } [get_ports { ft_data[2] }]; # B21, Bank 35
# set_property -dict { PACKAGE_PIN B5   IOSTANDARD LVCMOS33 } [get_ports { ft_data[3] }]; # B20, Bank 35
# set_property -dict { PACKAGE_PIN A5   IOSTANDARD LVCMOS33 } [get_ports { ft_data[4] }]; # B18, Bank 35
# set_property -dict { PACKAGE_PIN A4   IOSTANDARD LVCMOS33 } [get_ports { ft_data[5] }]; # B17, Bank 35
# set_property -dict { PACKAGE_PIN B4   IOSTANDARD LVCMOS33 } [get_ports { ft_data[6] }]; # B15, Bank 35
# set_property -dict { PACKAGE_PIN A3   IOSTANDARD LVCMOS33 } [get_ports { ft_data[7] }]; # B14, Bank 35
# set_property -dict { PACKAGE_PIN C7   IOSTANDARD LVCMOS33 } [get_ports { ft_data[8] }]; # B27, Bank 35
# set_property -dict { PACKAGE_PIN C6   IOSTANDARD LVCMOS33 } [get_ports { ft_data[9] }]; # B28, Bank 35
# set_property -dict { PACKAGE_PIN D6   IOSTANDARD LVCMOS33 } [get_ports { ft_data[10] }]; # B30, Bank 35
# set_property -dict { PACKAGE_PIN D5   IOSTANDARD LVCMOS33 } [get_ports { ft_data[11] }]; # B31, Bank 35
# set_property -dict { PACKAGE_PIN G5   IOSTANDARD LVCMOS33 } [get_ports { ft_data[12] }]; # B36, Bank 35
# set_property -dict { PACKAGE_PIN G4   IOSTANDARD LVCMOS33 } [get_ports { ft_data[13] }]; # B37, Bank 35
# set_property -dict { PACKAGE_PIN G2   IOSTANDARD LVCMOS33 } [get_ports { ft_data[14] }]; # A21, Bank 35
# set_property -dict { PACKAGE_PIN G1   IOSTANDARD LVCMOS33 } [get_ports { ft_data[15] }]; # A20, Bank 35
# set_property -dict { PACKAGE_PIN H2   IOSTANDARD LVCMOS33 } [get_ports { ft_be[0] }]; # A18, Bank 35
# set_property -dict { PACKAGE_PIN H1   IOSTANDARD LVCMOS33 } [get_ports { ft_be[1] }]; # A17, Bank 35
# set_property -dict { PACKAGE_PIN H4   IOSTANDARD LVCMOS33 } [get_ports { ft_rd }]; # A31, Bank 35
# set_property -dict { PACKAGE_PIN H5   IOSTANDARD LVCMOS33 } [get_ports { ft_wr }]; # A30, Bank 35
# set_property -dict { PACKAGE_PIN E5   IOSTANDARD LVCMOS33 } [get_ports { ft_oe }]; # B34, Bank 35
