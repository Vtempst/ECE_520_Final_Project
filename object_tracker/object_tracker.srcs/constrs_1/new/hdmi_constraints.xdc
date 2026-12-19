##################################################
# HDMI RX - Hot Plug Detection
##################################################

set_property -dict { PACKAGE_PIN W19 IOSTANDARD LVCMOS33 } [get_ports {hdmi_rx_hpd[0]}]


##################################################
# HDMI RX - DDC Interface
##################################################

set_property -dict { PACKAGE_PIN W18 IOSTANDARD LVCMOS33 } [get_ports {hdmi_rx_ddc_scl_io}]
set_property -dict { PACKAGE_PIN Y19 IOSTANDARD LVCMOS33 } [get_ports {hdmi_rx_ddc_sda_io}]


##################################################
# HDMI RX - TMDS Clock
##################################################

set_property -dict { PACKAGE_PIN U18 IOSTANDARD TMDS_33 } [get_ports {hdmi_rx_clk_p}]
set_property -dict { PACKAGE_PIN U19 IOSTANDARD TMDS_33 } [get_ports {hdmi_rx_clk_n}]


##################################################
# HDMI RX - TMDS Data
##################################################

set_property -dict { PACKAGE_PIN V20 IOSTANDARD TMDS_33 } [get_ports {hdmi_rx_data_p[0]}]
set_property -dict { PACKAGE_PIN W20 IOSTANDARD TMDS_33 } [get_ports {hdmi_rx_data_n[0]}]

set_property -dict { PACKAGE_PIN T20 IOSTANDARD TMDS_33 } [get_ports {hdmi_rx_data_p[1]}]
set_property -dict { PACKAGE_PIN U20 IOSTANDARD TMDS_33 } [get_ports {hdmi_rx_data_n[1]}]

set_property -dict { PACKAGE_PIN N20 IOSTANDARD TMDS_33 } [get_ports {hdmi_rx_data_p[2]}]
set_property -dict { PACKAGE_PIN P20 IOSTANDARD TMDS_33 } [get_ports {hdmi_rx_data_n[2]}]


##################################################
# HDMI TX - TMDS Clock
##################################################

set_property -dict { PACKAGE_PIN H16 IOSTANDARD TMDS_33 } [get_ports {hdmi_tx_clk_p}]
set_property -dict { PACKAGE_PIN H17 IOSTANDARD TMDS_33 } [get_ports {hdmi_tx_clk_n}]


##################################################
# HDMI TX - TMDS Data
##################################################

set_property -dict { PACKAGE_PIN D19 IOSTANDARD TMDS_33 } [get_ports {hdmi_tx_data_p[0]}]
set_property -dict { PACKAGE_PIN D20 IOSTANDARD TMDS_33 } [get_ports {hdmi_tx_data_n[0]}]

set_property -dict { PACKAGE_PIN C20 IOSTANDARD TMDS_33 } [get_ports {hdmi_tx_data_p[1]}]
set_property -dict { PACKAGE_PIN B20 IOSTANDARD TMDS_33 } [get_ports {hdmi_tx_data_n[1]}]

set_property -dict { PACKAGE_PIN B19 IOSTANDARD TMDS_33 } [get_ports {hdmi_tx_data_p[2]}]
set_property -dict { PACKAGE_PIN A20 IOSTANDARD TMDS_33 } [get_ports {hdmi_tx_data_n[2]}]


##################################################
# HDMI RX - Pixel Clock Constraint (720p60)
##################################################

create_clock -name hdmi_rx_pixel_clk \
    -period 13.468 \
    -waveform {0.000 6.734} \
    [get_ports hdmi_rx_clk_p]