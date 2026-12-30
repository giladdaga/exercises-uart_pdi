if {![namespace exists ::IMEX]} { namespace eval ::IMEX {} }
set ::IMEX::dataVar [file dirname [file normalize [info script]]]
set ::IMEX::libVar ${::IMEX::dataVar}/libs

create_library_set -name ls_TT_NoV_NoT\
   -timing\
    [list ${::IMEX::libVar}/mmmc/sc9_cln65lp_base_rvt_tt_typical_max_1p20v_25c.lib_ccs_tn]
create_library_set -name ls_SS_LoV_LoT\
   -timing\
    [list ${::IMEX::libVar}/mmmc/sc9_cln65lp_base_rvt_ss_typical_max_1p08v_m40c.lib_ccs_tn]
create_library_set -name ls_SS_LoV_HiT\
   -timing\
    [list ${::IMEX::libVar}/mmmc/sc9_cln65lp_base_rvt_ss_typical_max_1p08v_125c.lib_ccs_tn]
create_library_set -name ls_FF_HiV_LoT\
   -timing\
    [list ${::IMEX::libVar}/mmmc/sc9_cln65lp_base_rvt_ff_typical_min_1p32v_m40c.lib_ccs_tn]
create_library_set -name ls_FF_HiV_HiT\
   -timing\
    [list ${::IMEX::libVar}/mmmc/sc9_cln65lp_base_rvt_ff_typical_min_1p32v_125c.lib_ccs_tn]
create_timing_condition -name tc_TT_NoV_NoT\
   -library_sets [list ls_TT_NoV_NoT]
create_timing_condition -name tc_SS_LoV_LoT\
   -library_sets [list ls_SS_LoV_LoT]
create_timing_condition -name tc_SS_LoV_HiT\
   -library_sets [list ls_SS_LoV_HiT]
create_timing_condition -name tc_FF_HiV_LoT\
   -library_sets [list ls_FF_HiV_LoT]
create_timing_condition -name tc_FF_HiV_HiT\
   -library_sets [list ls_FF_HiV_HiT]
create_rc_corner -name rc_SS_LoV_HiT_Cworst\
   -pre_route_res 1\
   -post_route_res 1\
   -pre_route_cap 1\
   -post_route_cap 1\
   -post_route_cross_cap 1\
   -pre_route_clock_res 0\
   -pre_route_clock_cap 0\
   -temperature 125\
   -qrc_tech ${::IMEX::libVar}/mmmc/rc_SS_LoV_HiT_Cworst/qrcTechFile_RCgen
create_rc_corner -name rc_FF_HiV_LoT_Cbest\
   -pre_route_res 1\
   -post_route_res 1\
   -pre_route_cap 1\
   -post_route_cap 1\
   -post_route_cross_cap 1\
   -pre_route_clock_res 0\
   -pre_route_clock_cap 0\
   -temperature -40\
   -qrc_tech ${::IMEX::libVar}/mmmc/rc_FF_HiV_LoT_Cbest/qrcTechFile_RCgen
create_rc_corner -name rc_SS_LoV_LoT_Cworst\
   -pre_route_res 1\
   -post_route_res 1\
   -pre_route_cap 1\
   -post_route_cap 1\
   -post_route_cross_cap 1\
   -pre_route_clock_res 0\
   -pre_route_clock_cap 0\
   -temperature -40\
   -qrc_tech ${::IMEX::libVar}/mmmc/rc_SS_LoV_LoT_Cworst/qrcTechFile_RCgen
create_rc_corner -name rc_TT_NoV_NoT_Cworst\
   -pre_route_res 1\
   -post_route_res 1\
   -pre_route_cap 1\
   -post_route_cap 1\
   -post_route_cross_cap 1\
   -pre_route_clock_res 0\
   -pre_route_clock_cap 0\
   -temperature 25\
   -qrc_tech ${::IMEX::libVar}/mmmc/rc_TT_NoV_NoT_Cworst/qrcTechFile_RCgen
create_rc_corner -name rc_FF_HiV_HiT_Cbest\
   -pre_route_res 1\
   -post_route_res 1\
   -pre_route_cap 1\
   -post_route_cap 1\
   -post_route_cross_cap 1\
   -pre_route_clock_res 0\
   -pre_route_clock_cap 0\
   -temperature 125\
   -qrc_tech ${::IMEX::libVar}/mmmc/rc_FF_HiV_HiT_Cbest/qrcTechFile_RCgen
create_delay_corner -name dc_SS_LoV_HiT_Cworst\
   -timing_condition {tc_SS_LoV_HiT}\
   -rc_corner rc_SS_LoV_HiT_Cworst
create_delay_corner -name dc_TT_NoV_NoT_Cworst\
   -timing_condition {tc_TT_NoV_NoT}\
   -rc_corner rc_TT_NoV_NoT_Cworst
create_delay_corner -name dc_SS_LoV_LoT_Cworst\
   -timing_condition {tc_SS_LoV_LoT}\
   -rc_corner rc_SS_LoV_LoT_Cworst
create_delay_corner -name dc_FF_HiV_LoT_Cbest\
   -timing_condition {tc_FF_HiV_LoT}\
   -rc_corner rc_FF_HiV_LoT_Cbest
create_delay_corner -name dc_FF_HiV_HiT_Cbest\
   -timing_condition {tc_FF_HiV_HiT}\
   -rc_corner rc_FF_HiV_HiT_Cbest
create_constraint_mode -name cm_FUNC\
   -sdc_files\
    [list ${::IMEX::dataVar}/mmmc/modes/cm_FUNC/cm_FUNC.sdc]
create_analysis_view -name av_FUNC_FF_HiV_HiT_hold -constraint_mode cm_FUNC -delay_corner dc_FF_HiV_HiT_Cbest
create_analysis_view -name av_FUNC_TT_NoV_NoT_hold -constraint_mode cm_FUNC -delay_corner dc_TT_NoV_NoT_Cworst
create_analysis_view -name av_FUNC_SS_LoV_HiT_setup -constraint_mode cm_FUNC -delay_corner dc_SS_LoV_HiT_Cworst -latency_file ${::IMEX::dataVar}/mmmc/views/av_FUNC_SS_LoV_HiT_setup/latency.sdc
create_analysis_view -name av_FUNC_SS_LoV_LoT_setup -constraint_mode cm_FUNC -delay_corner dc_SS_LoV_LoT_Cworst
create_analysis_view -name av_FUNC_FF_HiV_LoT_hold -constraint_mode cm_FUNC -delay_corner dc_FF_HiV_LoT_Cbest -latency_file ${::IMEX::dataVar}/mmmc/views/av_FUNC_FF_HiV_LoT_hold/latency.sdc
set_analysis_view -setup [list av_FUNC_SS_LoV_HiT_setup] -hold [list av_FUNC_FF_HiV_LoT_hold]
