## =========================================================
## DAC3171 LVDS DATA PINS (14-bit)
## =========================================================
set_property PACKAGE_PIN D18 [get_ports {DAC_DATA_P[9]}]
set_property PACKAGE_PIN C19 [get_ports {DAC_DATA_N[9]}]

set_property PACKAGE_PIN H22 [get_ports {DAC_DATA_P[0]}]
set_property PACKAGE_PIN G22 [get_ports {DAC_DATA_N[0]}]

set_property PACKAGE_PIN H19 [get_ports {DAC_DATA_P[1]}]
set_property PACKAGE_PIN H20 [get_ports {DAC_DATA_N[1]}]

set_property PACKAGE_PIN F21 [get_ports {DAC_DATA_P[2]}]
set_property PACKAGE_PIN F22 [get_ports {DAC_DATA_N[2]}]

set_property PACKAGE_PIN F18 [get_ports {DAC_DATA_P[3]}]
set_property PACKAGE_PIN E18 [get_ports {DAC_DATA_N[3]}]

set_property PACKAGE_PIN G19 [get_ports {DAC_DATA_P[4]}]
set_property PACKAGE_PIN F19 [get_ports {DAC_DATA_N[4]}]

set_property PACKAGE_PIN E19 [get_ports {DAC_DATA_P[5]}]
set_property PACKAGE_PIN E20 [get_ports {DAC_DATA_N[5]}]

set_property PACKAGE_PIN D20 [get_ports {DAC_DATA_P[6]}]
set_property PACKAGE_PIN C20 [get_ports {DAC_DATA_N[6]}]

set_property PACKAGE_PIN E21 [get_ports {DAC_DATA_P[7]}]
set_property PACKAGE_PIN D21 [get_ports {DAC_DATA_N[7]}]

set_property PACKAGE_PIN B19 [get_ports {DAC_DATA_P[8]}]
set_property PACKAGE_PIN B20 [get_ports {DAC_DATA_N[8]}]

set_property PACKAGE_PIN G15 [get_ports {DAC_DATA_P[10]}]
set_property PACKAGE_PIN G16 [get_ports {DAC_DATA_N[10]}]

set_property PACKAGE_PIN B21 [get_ports {DAC_DATA_P[11]}]
set_property PACKAGE_PIN B22 [get_ports {DAC_DATA_N[11]}]

set_property PACKAGE_PIN C15 [get_ports {DAC_DATA_P[12]}]
set_property PACKAGE_PIN B15 [get_ports {DAC_DATA_N[12]}]

set_property PACKAGE_PIN B16 [get_ports {DAC_DATA_P[13]}]
set_property PACKAGE_PIN B17 [get_ports {DAC_DATA_N[13]}]

set_property IOSTANDARD LVDS_25 [get_ports {DAC_DATA_N[*]}]
set_property IOSTANDARD LVDS_25 [get_ports {DAC_DATA_P[*]}]

## =========================================================
## DAC3171 CLOCKS & CONTROL (LVDS)
## =========================================================
# CLK (differential)
set_property PACKAGE_PIN A18 [get_ports {DAC_CLK_P[0]}]
set_property PACKAGE_PIN A19 [get_ports {DAC_CLK_N[0]}]
set_property IOSTANDARD LVDS_25 [get_ports {DAC_CLK_P[0]}]
set_property IOSTANDARD LVDS_25 [get_ports {DAC_CLK_N[0]}]

# DATACLK (differential)
set_property PACKAGE_PIN C17 [get_ports {DAC_DATACLK_P[0]}]
set_property PACKAGE_PIN C18 [get_ports {DAC_DATACLK_N[0]}]
set_property IOSTANDARD LVDS_25 [get_ports {DAC_DATACLK_P[0]}]
set_property IOSTANDARD LVDS_25 [get_ports {DAC_DATACLK_N[0]}]

# DAC_SYNC
set_property PACKAGE_PIN A21 [get_ports {DAC_SYNC_P[0]}]
set_property PACKAGE_PIN A22 [get_ports {DAC_SYNC_N[0]}]
set_property IOSTANDARD LVDS_25 [get_ports {DAC_SYNC_P[0]}]
set_property IOSTANDARD LVDS_25 [get_ports {DAC_SYNC_N[0]}]

# DAC_ALIGN
set_property PACKAGE_PIN D22 [get_ports {DAC_ALIGN_P[0]}]
set_property PACKAGE_PIN C22 [get_ports {DAC_ALIGN_N[0]}]
set_property IOSTANDARD LVDS_25 [get_ports {DAC_ALIGN_P[0]}]
set_property IOSTANDARD LVDS_25 [get_ports {DAC_ALIGN_N[0]}]

## =========================================================
## DAC3171 SPI CONFIGURATION
## =========================================================
set_property PACKAGE_PIN J21 [get_ports DAC_SDO]
set_property IOSTANDARD LVCMOS33 [get_ports DAC_SDO]

set_property PACKAGE_PIN J18 [get_ports DAC_SDI]
set_property IOSTANDARD LVCMOS33 [get_ports DAC_SDI]

set_property PACKAGE_PIN K21 [get_ports DAC_SCK]
set_property IOSTANDARD LVCMOS33 [get_ports DAC_SCK]

set_property PACKAGE_PIN J20 [get_ports {DAC_CS[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {DAC_CS[0]}]

# ========================================================
# PLL 2 (8V97051) - PS SPI 0 (EMIO)
# ========================================================
set_property PACKAGE_PIN AA16 [get_ports -filter {NAME =~ *SPI0_SCLK_O_0*}]
set_property IOSTANDARD LVCMOS33 [get_ports -filter {NAME =~ *SPI0_SCLK_O_0*}]

set_property PACKAGE_PIN W15 [get_ports -filter {NAME =~ *SPI0_MOSI_O_0*}]
set_property IOSTANDARD LVCMOS33 [get_ports -filter {NAME =~ *SPI0_MOSI_O_0*}]

set_property PACKAGE_PIN Y15 [get_ports -filter {NAME =~ *SPI0_MISO_I_0*}]
set_property IOSTANDARD LVCMOS33 [get_ports -filter {NAME =~ *SPI0_MISO_I_0*}]

set_property PACKAGE_PIN V15 [get_ports -filter {NAME =~ *SPI0_SS_O_0*}]
set_property IOSTANDARD LVCMOS33 [get_ports -filter {NAME =~ *SPI0_SS_O_0*}]

# ========================================================
# PLL 1 (MAX2871) - PS SPI 1 (EMIO)
# ========================================================
set_property PACKAGE_PIN Y14 [get_ports -filter {NAME =~ *SPI1_SCLK_O_0*}]
set_property IOSTANDARD LVCMOS33 [get_ports -filter {NAME =~ *SPI1_SCLK_O_0*}]

set_property PACKAGE_PIN AA14 [get_ports -filter {NAME =~ *SPI1_MOSI_O_0*}]
set_property IOSTANDARD LVCMOS33 [get_ports -filter {NAME =~ *SPI1_MOSI_O_0*}]

set_property PACKAGE_PIN AA13 [get_ports -filter {NAME =~ *SPI1_MISO_I_0*}]
set_property IOSTANDARD LVCMOS33 [get_ports -filter {NAME =~ *SPI1_MISO_I_0*}]

set_property PACKAGE_PIN Y13 [get_ports -filter {NAME =~ *SPI1_SS_O_0*}]
set_property IOSTANDARD LVCMOS33 [get_ports -filter {NAME =~ *SPI1_SS_O_0*}]



# hop_index now uses XPM_CDC_HANDSHAKE. Its scoped max-delay/CDC constraints
# replace the previous broad false-path; source payload capture must be timed.
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets clk]
