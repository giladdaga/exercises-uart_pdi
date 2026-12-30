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
# Filename    : opt.tcl
# Author      : Slava Yuzhaninov (Slava.Yuzhaninov@biu.ac.il)
# Created     : Sat Aug 24 16:18:17 2019 (+0300)
# Last-Updated: Thu Sep 26 09:13:22 2019 (+0300)
#           By: Slava Yuzhaninov
#     Update #: 7
#
# Description : [FILL ME]
#
# ---------------------------------------------------------------------------------------------------------- #

# -----------------------
# Post Route Optimization
# -----------------------
# enics_start_stage "post_route_opt"
opt_design -post_route -setup -hold

# Optimize vias & wires:
set_db route_design_with_timing_driven false
set_db route_design_with_si_driven false
set_db route_design_detail_post_route_spread_wire true
set_db route_design_detail_use_multi_cut_via_effort high
route_design -wire_opt
route_design -via_opt
set_db route_design_detail_post_route_spread_wire false
set_db route_design_with_timing_driven true
set_db route_design_with_si_driven true

# delete_route_blockages -all route <<<<<<< Cause error check with slava ???

check_drc
check_connectivity
check_process_antenna

#enics_create_stage_reports -check_drc yes -check_connectivity yes -save_db yes
# suspend
