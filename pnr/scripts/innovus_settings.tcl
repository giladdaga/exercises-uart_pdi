#
#                        Copyright (C) 2015-2019 by EnICS Labs
#                         01
#                       01 10
#                      1 10 010101010              1010     0101010    1010101
#                      1 10         0              1  0    10     0   0      1
#                      1   1010101010              1  0   01  01010  1   10101
#                       010                        1  0   0  10      1  0
#                     01  01            01010101   1  0  1  01       1  01
#                    10 01 1010101010  10       0  1  0  1  0        10  10
#                    1  01          0  1   10   0  1  0  1  0         0    1
#                    10   01010101010  1  01 1  0  1  0  1  0          10   0
#                     01010            1  0  1  0  1  0  1  0           01   1
#                     0101             1  0  1  0  1  0  1  01           10  1
#                    1    0            1  0  1  0  1  0   0  10           0  1
#                   0  10 01010101010  1  0  1  0  1  0   01  01010  10101   1
#                   0 0 0           0  1  0  1  0  1  0    10     0  1      01
#                   0 01  01010101010  1010  1010  1010     0101010  10101010
#                   0    1
#                    1010
#                            ------<< System-on-Chip Lab >>-------
#
# This module is confidential and proprietary property of EnICS Labs and the possession or use
# of this file requires a written license from EnICS Labs.
#
#
# Note: This header template is automatically generated with EMACS template defined in:
#    (1) ~$USER/.emacs.d/handy_functions.el
#    (2) ~$USER/.emacs.d/init.el
# ---------------------------------------------------------------------------------------------------------- #
#
# Category    : [FILL ME]
# Title       : [FILL ME]
# Project     : Global
# Filename    : innovus_settings.tcl
# Author      : Slava Yuzhaninov (Slava.Yuzhaninov@biu.ac.il)
# Created     : Sun Aug 18 18:48:26 2019 (+0300)
# Last-Updated: Sat Aug 24 18:36:35 2019 (+0300)
#           By: Slava Yuzhaninov
#     Update #: 31
#
# Description : [FILL ME]
#
# ---------------------------------------------------------------------------------------------------------- #

set_preference ShowUnplacedInst 1

set_db design_process_node                $tech(TSMC_PROC_NODE)
#set_db write_db_auto_save_user_globals    true

set_db timing_analysis_cppr               both
set_db timing_analysis_type               ocv
set_db delaycal_equivalent_waveform_model propagation
set_db si_glitch_enable_report            true

set_db timing_report_fields "timing_point cell arc flags edge fanout load wire_load pin_load transition annotation delay stage_count arrival"

##,----------------------------------
##| Apply defines for physical cells:
##`----------------------------------

# Endcaps:
set_db add_endcaps_boundary_tap true
set_db add_endcaps_prefix       ENDCAP
set_db add_endcaps_left_edge    $tech(ENDCAP_CELL)
set_db add_endcaps_right_edge   $tech(ENDCAP_CELL)

# Welltaps:
set_db  add_well_taps_rule            $tech(WELL_TAP_MAX_DISTANCE)
set_db  add_well_taps_cell            $tech(WELLTAP_CELL)

# Core fillers:
set_db  add_fillers_cells             $tech(USABLE_FILLER_CELLS)

# Antennas:
set_db route_design_antenna_diode_insertion true
set_db route_design_antenna_cell_name       $tech(ANTENNA_CELL)

# Tie-offs:
set_db add_tieoffs_prefix       TIE
set_db add_tieoffs_cells        $tech(tie_cells)
set_db add_tieoffs_max_fanout   20
set_db add_tieoffs_max_distance 20




##,-----------
##| Floorplan:
##`-----------
set_db floorplan_default_blockage_name_prefix FP_BLK


##,------------------------
##| Global Routing Settings
##`------------------------
set_db route_early_global_top_routing_layer    $design(MAX_ROUTE_LAYER)
set_db route_early_global_bottom_routing_layer $design(MIN_ROUTE_LAYER)

set_db route_design_top_routing_layer          $design(MAX_ROUTE_LAYER)
set_db route_design_bottom_routing_layer       $design(MIN_ROUTE_LAYER)


# set_db assign_pins_max_layer                $design(MAX_ROUTE_LAYER)
# set_db assign_pins_min_layer                $design(MIN_ROUTE_LAYER)

# New syntax in Innovus version 1911 
set_db assign_pins_top_layer       $design(MAX_ROUTE_LAYER)
set_db assign_pins_bottom_layer    $design(MIN_ROUTE_LAYER)

set_db route_design_strict_honor_route_rule false; # Do not honor NDR for better DRC fix rate


# Placement:
set_db  opt_new_inst_prefix "place_opt_inst_"
set_db  opt_new_net_prefix  "place_opt_net_"



# CTS:
set_db opt_new_inst_prefix "cts_opt_inst_"
set_db opt_new_net_prefix  "cts_opt_net_"

set_db cts_inverter_cells      $tech(CLOCK_INVERTERS)
set_db cts_buffer_cells        $tech(CLOCK_BUFFERS)
set_db cts_clock_gating_cells  $tech(CLOCK_GATES)


##,-------------------------------------------
##| Clock Non-Default Rules (NDR) definitions:
##`-------------------------------------------
if { $design(CLK_SHIELD) == 1 } {

    if { $design(FULLCHIP_OR_MACRO) == "FULLCHIP" } {
        # Single spacing if VSS shield is applied:
        if {[expr $design(CLK_TOP_MULT)-1] > 1} {
            create_route_rule -name $design(CLK_TOP_NDR_WITH_SHIELD_NAME)   \
                -spacing_multiplier "$design(CLK_TOP_NDR_LAYERS) [expr $design(CLK_TOP_MULT)-1]" \
                -width_multiplier   "$design(CLK_TOP_NDR_LAYERS) $design(CLK_TOP_MULT)" \
                -min_cut            "$design(CLK_TOP_NDR_VIAS)   $design(CLK_TOP_MULT)"
        } else {
            create_route_rule -name $design(CLK_TOP_NDR_WITH_SHIELD_NAME)   \
                -width_multiplier   "$design(CLK_TOP_NDR_LAYERS) $design(CLK_TOP_MULT)" \
                -min_cut            "$design(CLK_TOP_NDR_VIAS)   $design(CLK_TOP_MULT)"
        }

        create_route_type -name clk_top -route_rule $design(CLK_TOP_NDR_WITH_SHIELD_NAME) -shield_net $design(digital_gnd) \
            -top_preferred_layer    $design(CLK_TOP_TOP_ROUTING_LAYER) \
            -bottom_preferred_layer $design(CLK_TOP_BOTTOM_ROUTING_LAYER)
    }

    if {[expr $design(CLK_TRUNK_MULT)-1] > 1} {
        create_route_rule -name $design(CLK_TRUNK_NDR_WITH_SHIELD_NAME)   \
            -spacing_multiplier "$design(CLK_TRUNK_NDR_LAYERS) [expr $design(CLK_TRUNK_MULT)-1]" \
            -width_multiplier   "$design(CLK_TRUNK_NDR_LAYERS) $design(CLK_TRUNK_MULT)" \
            -min_cut            "$design(CLK_TRUNK_NDR_VIAS)   $design(CLK_TRUNK_MULT)"
    } else {
        create_route_rule -name $design(CLK_TRUNK_NDR_WITH_SHIELD_NAME)   \
            -width_multiplier   "$design(CLK_TRUNK_NDR_LAYERS) $design(CLK_TRUNK_MULT)" \
            -min_cut            "$design(CLK_TRUNK_NDR_VIAS)   $design(CLK_TRUNK_MULT)"
    }

    create_route_type -name clk_trunk -route_rule $design(CLK_TRUNK_NDR_WITH_SHIELD_NAME) -shield_net $design(digital_gnd) \
        -top_preferred_layer    $design(CLK_TRUNK_TOP_ROUTING_LAYER) \
        -bottom_preferred_layer $design(CLK_TRUNK_BOTTOM_ROUTING_LAYER)

} else {

    if { $design(FULLCHIP_OR_MACRO) == "FULLCHIP" } {
        create_route_rule -name $design(CLK_TOP_NDR_WITH_SHIELD_NAME)   \
            -spacing_multiplier "$design(CLK_TOP_NDR_LAYERS) $design(CLK_TOP_MULT)" \
            -width_multiplier   "$design(CLK_TOP_NDR_LAYERS) $design(CLK_TOP_MULT)" \
            -min_cut            "$design(CLK_TOP_NDR_VIAS)   $design(CLK_TOP_MULT)"

        create_route_type -name clk_top  -route_rule $design(CLK_TOP_NDR_NO_SHIELD_NAME) \
            -top_preferred_layer    $design(CLK_TOP_TOP_ROUTING_LAYER) \
            -bottom_preferred_layer $design(CLK_TOP_BOTTOM_ROUTING_LAYER)
    }

    create_route_rule -name $clk_trunk_ndr   \
        -spacing_multiplier "$design(CLK_TRUNK_NDR_LAYERS) $design(CLK_TRUNK_MULT)" \
        -width_multiplier   "$design(CLK_TRUNK_NDR_LAYERS) $design(CLK_TRUNK_MULT)" \
        -min_cut            "$design(CLK_TRUNK_NDR_VIAS)   $design(CLK_TRUNK_MULT)"

    create_route_type -name clk_trunk -route_rule $design(CLK_TRUNK_NDR_NO_SHIELD_NAME) \
        -top_preferred_layer    $design(CLK_TRUNK_TOP_ROUTING_LAYER) \
        -bottom_preferred_layer $design(CLK_TRUNK_BOTTOM_ROUTING_LAYER)
}

##,-------------------------------------
##| Apply NDRs to the CTS routing types:
##`-------------------------------------
if { $design(FULLCHIP_OR_MACRO) == "FULLCHIP" } { set_db cts_route_type_top clk_top }
set_db cts_route_type_trunk clk_trunk

##,---------
##| Routing:
##`---------
set_db route_design_with_via_in_pin true; # Defined in ARM SC user scripts
set_db opt_new_inst_prefix "route_opt_inst_"
set_db opt_new_net_prefix  "route_opt_net_"



##,--------------
##| Optimization:
##`--------------
set_db opt_fix_fanout_load    true
set_db opt_fix_hold_verbose   true
set_db opt_fix_hold_lib_cells $tech(HOLD_FIX_CELLS)
