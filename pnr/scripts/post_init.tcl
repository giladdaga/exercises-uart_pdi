
##,------------------------------------------------------
##| Ensure site & ports alignment for easier integration:
##`------------------------------------------------------

# Vertical tracks alignment (across x-axis):
set vert_ports_metals {M2};     # Used metals on vertical ports
set vert_ports_pitch_x $tech(CORE_SITE_WIDTH); # Initial alignment requirement
foreach m $vert_ports_metals {
    lappend vert_ports_pitch_x [get_db [get_db layers $m] .pitch_x]
}

# Horizontal tracks alignment (across y-axis):
set hor_ports_metals {M3};     # Used metals on horizontal ports
set hor_ports_pitch_y $tech(CORE_SITE_HEIGHT); # Initial alignment requirement
foreach m $hor_ports_metals {
    lappend hor_ports_pitch_y [get_db [get_db layers $m] .pitch_y]
}

# Round core & boundary dimensions to horizontal/vertical LCMs for routing alignment:

set core_width  [round_to_grid [lcm_lst $vert_ports_pitch_x] 280]
set core_height [round_to_grid [lcm_lst $hor_ports_pitch_y] 280]

set x_margin    [round_to_grid [lcm_lst $vert_ports_pitch_x] [expr 3 * $tech(CORE_SITE_HEIGHT)] down]
set y_margin    [round_to_grid [lcm_lst $hor_ports_pitch_y] [expr 3 * $tech(CORE_SITE_HEIGHT)]]

create_floorplan -core_size [list $core_width $core_height $x_margin $y_margin $x_margin $y_margin] -core_margins_by die -flip s

# Create Core Ring:
add_rings -type core_rings -follow core \
    -nets "$design(digital_vdd) $design(digital_gnd)" \
    -layer {top M1 bottom M1 left M2 right M2} \
    -width {top 2.1 bottom 2.1 left 2.4 right 2.4} \
    -spacing 0.5 -offset {top 0.65 bottom 0.65 left 0.0 right 0.0}

#,--------------------------------------
#| Create PG pins on core ring elements:
#`--------------------------------------
deselect_obj -all
select_routes -shapes ring
foreach sroute_el [get_db selected] {
   set net   [get_db $sroute_el .net.base_name]
   set layer [get_db $sroute_el .layer.name]
   set rect  [get_db $sroute_el .rect]
   create_pg_pin -net $net -name $net -geometry "$layer [join $rect]" -dir inout
}
deselect_obj -all



# Add power stripes in the middle of the core:
add_stripes -nets "$design(digital_vdd) $design(digital_gnd)" \
    -direction vertical \
    -extend_to design_boundary \
    -layer M4 -spacing 0.5 -width 2.0 \
    -start 20 -number_of_sets 5 -set_to_set_distance 55


# Connect Follow Pins:
route_special -connect { core_pin } -nets  "$design(digital_gnd) $design(digital_vdd)" -detailed_log

add_well_taps -cell $tech(WELLTAP_CELL) -checker_board -prefix BOUNDARY \
    -cell_interval [expr 2 * $tech(WELL_TAP_MAX_DISTANCE)]
check_well_taps -max_distance $tech(WELL_TAP_MAX_DISTANCE)

# Spread all 2052 pins clockwise around the macro perimeter on M3:
edit_pin -spread_type start -spread_direction clockwise -layer M3  \
    -start "0 20" \
    -spacing 2 -unit TRACK \
    -pin [get_db [get_ports {*}] .name] \
    -fix_overlap 1
    
    
# Create routing blockages on boundaries, to distant unpredictable metal jumps from the macro's edges:
deselect_obj -all
select_routes -shapes ring -direction h -nets VSS
set boxes_to_hor_route_block [get_db selected .rect]
deselect_obj -all
select_routes -shapes ring -direction v -nets VSS
set boxes_to_ver_route_block [get_db selected .rect]
deselect_obj -all

