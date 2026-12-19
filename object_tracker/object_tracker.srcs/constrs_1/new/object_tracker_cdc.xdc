# ============================================================
# Object Tracker CDC Timing Constraints
# ============================================================

# Clock domains:
# AXI Clock   = 100 MHz   (10.000 ns)
# Pixel Clock = 74.25 MHz (13.468 ns)

# ============================================================
# Configuration CDC: AXI -> Pixel
# 50-bit configuration payload
# ============================================================

set config_src [get_cells -hierarchical -filter {
    NAME =~ */config_cdc_insta/config_hold_axi_reg*
}]

set config_dst [get_cells -hierarchical -filter {
    NAME =~ */config_cdc_insta/config_pixel_reg*
}]

set_max_delay -datapath_only 10.000 \
    -from $config_src \
    -to $config_dst


# ============================================================
# Snapshot CDC: Pixel -> AXI
# 97-bit snapshot payload
# ============================================================

set snapshot_src [get_cells -hierarchical -filter {
    NAME =~ */snapshot_cdc_insta/snapshot_hold_pixel_reg*
}]

set snapshot_dst [get_cells -hierarchical -filter {
    NAME =~ */snapshot_cdc_insta/snapshot_axi_reg*
}]

set_max_delay -datapath_only 10.000 \
    -from $snapshot_src \
    -to $snapshot_dst

# ============================================================
# Single-bit CDC synchronizers
# ============================================================

# Configuration request: AXI -> Pixel
set_false_path -to [get_pins -hierarchical -filter {
    NAME =~ */config_cdc_insta/req_sync_pixel_reg[0]/D
}]

# Configuration acknowledgment: Pixel -> AXI
set_false_path -to [get_pins -hierarchical -filter {
    NAME =~ */config_cdc_insta/ack_sync_axi_reg[0]/D
}]

# Snapshot request: AXI -> Pixel
set_false_path -to [get_pins -hierarchical -filter {
    NAME =~ */snapshot_cdc_insta/req_sync_pixel_reg[0]/D
}]

# Snapshot acknowledgment: Pixel -> AXI
set_false_path -to [get_pins -hierarchical -filter {
    NAME =~ */snapshot_cdc_insta/ack_sync_axi_reg[0]/D
}]

# Pixel-domain readiness: Pixel -> AXI
set_false_path -to [get_pins -hierarchical -filter {
    NAME =~ */pixel_ready_sync_reg[0]/D
}]

# ============================================================
# Asynchronous reset synchronizer timing exceptions
# ============================================================

# AXI-domain reset synchronizer
set_false_path -to [get_pins -hierarchical -filter {
    NAME =~ */axi_reset_insta/reset_sync_reg*/CLR
}]

# Pixel-domain reset synchronizer
set_false_path -to [get_pins -hierarchical -filter {
    NAME =~ */pixel_reset_insta/reset_sync_reg*/CLR
}]

# ============================================================
# HDMI pixel reset controller
# ============================================================

set_false_path -to [get_pins -hierarchical -filter {
    NAME =~ */pixel_reset_controll_0/*reset_sync_reg*/CLR
}]    