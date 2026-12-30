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
# Filename    : route.tcl
# Author      : Slava Yuzhaninov (Slava.Yuzhaninov@biu.ac.il)
# Created     : Sat Aug 24 16:17:28 2019 (+0300)
# Last-Updated: Thu Sep 26 07:10:04 2019 (+0300)
#           By: Slava Yuzhaninov
#     Update #: 6
#
# Description : [FILL ME]
#
# ---------------------------------------------------------------------------------------------------------- #

############################################
# Route
############################################
# enics_start_stage "route"

set_db delaycal_enable_si true
set_db extract_rc_engine post_route
set_db extract_rc_effort_level medium
set_db extract_rc_coupled true

set_db route_design_with_timing_driven true
set_db route_design_with_si_driven true
set_db route_design_detail_use_multi_cut_via_effort medium

route_design
#enics_create_stage_reports -check_drc yes -check_connectivity yes -save_db yes
delete_obj [get_db place_blockages]
#suspend
add_fillers
#suspend
