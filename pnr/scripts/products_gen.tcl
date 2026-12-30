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
# Filename    : products_gen.tcl
# Author      : Slava Yuzhaninov (Slava.Yuzhaninov@biu.ac.il)
# Created     : Thu Sep 26 09:23:55 2019 (+0300)
# Last-Updated: Thu Sep 26 10:22:45 2019 (+0300)
#           By: Slava Yuzhaninov
#     Update #: 20
#
# Description : [FILL ME]
#
# ---------------------------------------------------------------------------------------------------------- #

set design_stamp    [get_db designs .name]_${design(time_stamp)}

#######
# LEF #
#######
write_lef_abstract ${design(prod_dir)}/lef/[get_db designs .name].lef \
    -extract_block_pg_pin_layers "M1 M2" -pg_pin_layers "M1 M2" -top_layer $design(MAX_ROUTE_LAYER) -stripe_pins

##########
## GDS: ##
##########
set_db write_stream_text_size 0.04;   # Set the fonts to be much smaller than the default
write_stream ${design(prod_dir)}/gds/${design_stamp}.gds.gz -merge $tech(ALL_GDS) -mode NOFILL -map_file $tech(GDS_LAYER_MAP)

######################
## Netlist for LVS: ##
######################
set void_cells [concat $tech(USABLE_FILLER_CELLS) $tech(ENDCAP_CELL) $tech(WELLTAP_CELL) $tech(ANTENNA_CELL)]
write_netlist ${design(prod_dir)}/netlist/${design_stamp}.v -exclude_leaf_cells -exclude_insts_of_cells $void_cells
write_netlist ${design(prod_dir)}/netlist/${design_stamp}_phys.v -phys -exclude_leaf_cells
write_netlist ${design(prod_dir)}/netlist/${design_stamp}_tmps.v -exclude_leaf_cells

#######
# DEF #
#######
set_db write_def_include_lef_ndr  1
set_db write_def_include_lef_vias 1
set_db write_def_lef_out_version  5.8
write_def -routing -floorplan -netlist ${design(prod_dir)}/def/${design_stamp}.5p8.def.gz -used_via

########
# SPEF #
########
foreach corner [get_db rc_corners .name] {
    write_parasitics -spef ${design(prod_dir)}/spef/${corner}_${design_stamp}.spef.gz -rc_corner $corner
}

#######
# SDF #
#######
write_sdf ${design(prod_dir)}/sdf/${design_stamp}.sdf \
    -recompute_delaycal -precision 4 -delimiter . -target_application verilog

#######
# LIB #
#######
set analysis_views_list [concat [get_db designs .analysis_views.name -regexp .*setup] [get_db designs .analysis_views.name -regexp .*hold]]
set_analysis_view -setup  $analysis_views_list -hold  $analysis_views_list
foreach view $analysis_views_list {
    write_timing_model -cell_name [get_db designs .name] ${design(prod_dir)}/lib/${view}.lib -view ${view}
}

# suspend
