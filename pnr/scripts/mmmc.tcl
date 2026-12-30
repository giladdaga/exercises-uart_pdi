
#########################
## Setup library sets: ##
#########################
set TSMC_RVT_SC_SS_LoV_HiT_ptrn ${tech(RVT_SC_PATTERN)}_ss_typical_max_1p08v_125c
create_library_set -name ls_SS_LoV_HiT \
    -timing [list \
                 $paths(RVT_SC_LIB_ROOT)/${TSMC_RVT_SC_SS_LoV_HiT_ptrn}.lib_ccs_tn
            ]

set TSMC_RVT_SC_SS_LoV_LoT_ptrn ${tech(RVT_SC_PATTERN)}_ss_typical_max_1p08v_m40c
create_library_set -name ls_SS_LoV_LoT \
    -timing [list \
                 $paths(RVT_SC_LIB_ROOT)/${TSMC_RVT_SC_SS_LoV_LoT_ptrn}.lib_ccs_tn
            ]

########################
## Hold library sets: ##
########################
set TSMC_RVT_SC_FF_HiV_LoT_ptrn ${tech(RVT_SC_PATTERN)}_ff_typical_min_1p32v_m40c
create_library_set -name ls_FF_HiV_LoT \
    -timing [list \
                 $paths(RVT_SC_LIB_ROOT)/${TSMC_RVT_SC_FF_HiV_LoT_ptrn}.lib_ccs_tn
            ]

set TSMC_RVT_SC_FF_HiV_HiT_ptrn ${tech(RVT_SC_PATTERN)}_ff_typical_min_1p32v_125c
create_library_set -name ls_FF_HiV_HiT \
    -timing [list \
                 $paths(RVT_SC_LIB_ROOT)/${TSMC_RVT_SC_FF_HiV_HiT_ptrn}.lib_ccs_tn
            ]

set TSMC_RVT_SC_TT_NoV_NoT_ptrn ${tech(RVT_SC_PATTERN)}_tt_typical_max_1p20v_25c
create_library_set -name ls_TT_NoV_NoT \
    -timing [list \
                 $paths(RVT_SC_LIB_ROOT)/${TSMC_RVT_SC_TT_NoV_NoT_ptrn}.lib_ccs_tn
            ]


##,-------------------
##| Timing conditions:
##`-------------------
create_timing_condition -name tc_SS_LoV_LoT -library_set ls_SS_LoV_LoT
create_timing_condition -name tc_SS_LoV_HiT -library_set ls_SS_LoV_HiT
create_timing_condition -name tc_FF_HiV_LoT -library_set ls_FF_HiV_LoT
create_timing_condition -name tc_FF_HiV_HiT -library_set ls_FF_HiV_HiT
create_timing_condition -name tc_TT_NoV_NoT -library_set ls_TT_NoV_NoT


##,------------
##| RC corners:
##`------------


create_rc_corner \
    -name        rc_SS_LoV_HiT_Cworst \
    -temperature 125 \
    -qrc_tech    $paths(QRC_ROOT)/${TSMC_RVT_SC_SS_LoV_HiT_ptrn}.cl/qrcTechFile_RCgen

create_rc_corner \
    -name        rc_SS_LoV_LoT_Cworst \
    -temperature -40 \
    -qrc_tech    $paths(QRC_ROOT)/${TSMC_RVT_SC_SS_LoV_LoT_ptrn}.cl/qrcTechFile_RCgen

create_rc_corner \
    -name        rc_FF_HiV_LoT_Cbest \
    -temperature -40 \
    -qrc_tech    $paths(QRC_ROOT)/${TSMC_RVT_SC_FF_HiV_LoT_ptrn}.cl/qrcTechFile_RCgen

create_rc_corner \
    -name        rc_FF_HiV_HiT_Cbest \
    -temperature 125 \
    -qrc_tech    $paths(QRC_ROOT)/${TSMC_RVT_SC_FF_HiV_HiT_ptrn}.cl/qrcTechFile_RCgen

create_rc_corner \
    -name        rc_TT_NoV_NoT_Cworst \
    -temperature 25 \
    -qrc_tech    $paths(QRC_ROOT)/${TSMC_RVT_SC_TT_NoV_NoT_ptrn}.cl/qrcTechFile_RCgen



##,---------------
##| Delay corners:
##`---------------
create_delay_corner -name dc_SS_LoV_HiT_Cworst -timing_condition tc_SS_LoV_HiT -rc_corner rc_SS_LoV_HiT_Cworst
create_delay_corner -name dc_SS_LoV_LoT_Cworst -timing_condition tc_SS_LoV_LoT -rc_corner rc_SS_LoV_LoT_Cworst
create_delay_corner -name dc_FF_HiV_HiT_Cbest  -timing_condition tc_FF_HiV_HiT -rc_corner rc_FF_HiV_HiT_Cbest
create_delay_corner -name dc_FF_HiV_LoT_Cbest  -timing_condition tc_FF_HiV_LoT -rc_corner rc_FF_HiV_LoT_Cbest
create_delay_corner -name dc_TT_NoV_NoT_Cworst -timing_condition tc_TT_NoV_NoT -rc_corner rc_TT_NoV_NoT_Cworst


##,------------------
##| Constraint modes:
##`------------------
create_constraint_mode -name cm_FUNC -sdc_files $design(functional_sdc)


##,----------------
##| Analysis views:
##`----------------
create_analysis_view -name av_FUNC_SS_LoV_HiT_setup -delay_corner dc_SS_LoV_HiT_Cworst -constraint_mode cm_FUNC
create_analysis_view -name av_FUNC_SS_LoV_LoT_setup -delay_corner dc_SS_LoV_LoT_Cworst -constraint_mode cm_FUNC
create_analysis_view -name av_FUNC_FF_HiV_HiT_hold  -delay_corner dc_FF_HiV_HiT_Cbest  -constraint_mode cm_FUNC
create_analysis_view -name av_FUNC_FF_HiV_LoT_hold  -delay_corner dc_FF_HiV_LoT_Cbest  -constraint_mode cm_FUNC
create_analysis_view -name av_FUNC_TT_NoV_NoT_hold  -delay_corner dc_TT_NoV_NoT_Cworst -constraint_mode cm_FUNC


##,-----------------------------
##| Apply active analysis views:
##`-----------------------------
set_analysis_view \
    -setup [get_db analysis_views .name -regexp .*setup] \
    -hold  [get_db analysis_views .name -regexp .*hold]
    
    
