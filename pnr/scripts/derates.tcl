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
# Filename    : derates.tcl
# Author      : Slava Yuzhaninov (Slava.Yuzhaninov@biu.ac.il)
# Created     : Tue Aug 20 17:21:42 2019 (+0300)
# Last-Updated: Tue Aug 20 18:00:54 2019 (+0300)
#           By: Slava Yuzhaninov
#     Update #: 10
#
# Description : [FILL ME]
#
# ---------------------------------------------------------------------------------------------------------- #

#                    |   delay corner name    | P  | S/H |  rVt  |
set dvdt_derates { \
                       { dc_SS_LoV_HiT_Cworst   SS    S     5.0   } \
                       { dc_SS_LoV_LoT_Cworst   SS    S     5.0   } \
                       { dc_FF_HiV_HiT_Cbest    FF    H     10.0  } \
                       { dc_FF_HiV_LoT_Cbest    FF    H     10.0  } \
                       { dc_TT_NoV_NoT_Cworst   TT    H     0.0   } \
                   }


foreach dc [all_delay_corners] {

    set delay_corner_derate_map [lsearch -inline -index 0 $dvdt_derates $dc]
    if {$delay_corner_derate_map eq ""} {
        puts "ERROR: $dc not found among dvdt derates"
        continue
    }

    set dc_name [lindex $delay_corner_derate_map 0]
    set process [lindex $delay_corner_derate_map 1]
    set check   [lindex $delay_corner_derate_map 2]
    set d_rvt   [lindex $delay_corner_derate_map 3]

    if {$check eq "S"} {
        set_timing_derate -delay_corner $dc_name -cell_delay -add -clock -early [expr -($d_rvt) / 100.0] *_A9TR
    } else {
        if {$process eq "SS"} {
            set_timing_derate -delay_corner $dc_name -cell_delay -add -data  -early [expr -($d_rvt) / 100.0] *_A9TR
            set_timing_derate -delay_corner $dc_name -cell_delay -add -clock -early [expr -($d_rvt) / 100.0] *_A9TR
        } else {
            set_timing_derate -delay_corner $dc_name -cell_delay -add -clock -late  [expr ($d_rvt) / 100.0]  *_A9TR
        }
    }
}
