####################################
# AES-128 custom PDN configuration
####################################

# Global power connections
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {^VDD$} -power
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {^VDDPE$}
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {^VDDCE$}
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {VPWR}
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {VPB}

add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {^VSS$} -ground
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {^VSSE$}
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {VGND}
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {VNB}

global_connect

# Core voltage domain
set_voltage_domain -name {CORE} -power {VDD} -ground {VSS}

# Standard-cell PDN grid
define_pdn_grid -name {grid} -voltage_domains {CORE} -pins {met5}

# Power ring: MET4 vertical, MET5 horizontal
add_pdn_ring -grid {grid} \
    -layers {met4 met5} \
    -widths {1.6 1.6} \
    -spacings {0.4 1.6} \
    -core_offsets {2.0 2.0}

# Follow-pin rails
add_pdn_stripe -grid {grid} \
    -layer {met1} -width {0.48} \
    -pitch {5.44} -offset {0} -followpins

# Vertical MET4 straps, extended to ring
add_pdn_stripe -grid {grid} \
    -layer {met4} -width {1.6} \
    -pitch {27.14} -offset {13.57} \
    -extend_to_core_ring

# Horizontal MET5 straps, extended to ring
add_pdn_stripe -grid {grid} \
    -layer {met5} -width {1.6} \
    -pitch {27.2} -offset {13.6} \
    -extend_to_core_ring

# Layer connections
add_pdn_connect -grid {grid} -layers {met1 met4}
add_pdn_connect -grid {grid} -layers {met4 met5}

# Macro grids retained from the platform configuration
define_pdn_grid -name {CORE_macro_grid_1} -voltage_domains {CORE} -macro \
    -orient {R0 R180 MX MY} -halo {2.0 2.0 2.0 2.0} -default -grid_over_boundary
add_pdn_connect -grid {CORE_macro_grid_1} -layers {met4 met5}

define_pdn_grid -name {CORE_macro_grid_2} -voltage_domains {CORE} -macro \
    -orient {R90 R270 MXR90 MYR90} -halo {2.0 2.0 2.0 2.0} -default -grid_over_boundary
add_pdn_connect -grid {CORE_macro_grid_2} -layers {met4 met5}
