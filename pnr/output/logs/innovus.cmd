#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Wed Dec 30 15:28:09 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v25.12-s079_1 (64bit) 11/18/2025 12:56 (Linux 4.18.0-305.el8.x86_64)
#@(#)CDS: NanoRoute 25.12-s079_1 NR251112-0044/25_12-UB (database version 18.20.680) {superthreading v2.20}
#@(#)CDS: AAE 25.12-s028 (64bit) 11/18/2025 (Linux 4.18.0-305.el8.x86_64)
#@(#)CDS: CTE 25.12-s024_1 () Nov 12 2025 02:41:04 ( )
#@(#)CDS: SYNTECH 25.12-s006_1 () Oct 30 2025 11:18:17 ( )
#@(#)CDS: CPE v25.12-s020
#@(#)CDS: IQuantus/TQuantus 24.1.0-s365 (64bit) Mon Oct 13 00:44:28 PDT 2025 (Linux 4.18.0-305.el8.x86_64)

#@ source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/run_pnr_flow.tcl
#@ Begin verbose source (pre): source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/run_pnr_flow.tcl
set design(TOPLEVEL) uart_pdi
#@ source $::env(PD_ENV)/pnr/scripts/project_defines.tcl
#@ Begin verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/project_defines.tcl (pre)
set PROJNAME "uart_pdi"
set tech(TSMC_PROC_NODE)  65
set tech(CORE_SITE)       cln${tech(TSMC_PROC_NODE)}lp
set tech(IO_SITE)         TBD_cln${tech(TSMC_PROC_NODE)}lp
set tech(METAL_STACK)     1p9m_6x2z
set tech(TRACKS)          9
set paths(TSMC_ROOT)      /data/tsmc/65LP
set paths(ARM_FE_ROOT)    $paths(TSMC_ROOT)/dig_libs/ARM_FEONLY/arm/tsmc/$tech(CORE_SITE)
set paths(ARM_BE_ROOT)    $paths(TSMC_ROOT)/dig_libs/ARM_BE/arm/tsmc/$tech(CORE_SITE)
set paths(IO_ROOT)        $paths(TSMC_ROOT)/dig_libs/ARM_BE/TSMCHOME_fb/digital
set paths(POND_PAD_ROOT)  $paths(TSMC_ROOT)/dig_libs/ARM_BE/TSMCHOME/digital/Back_End
set tech(TECH_LEF)        $paths(ARM_FE_ROOT)/arm_tech/r2p0/lef/${tech(METAL_STACK)}/sc${tech(TRACKS)}_tech.lef
set tech(TSMC_IO_PTRN)    tpdn65lpnv2od3
set tech(IO_LEF)          /project/generic/users/slavay/ws/arm65_flow/ios/tpdn65lpnv2od3_9lm_myfix.lef
set tech(IO_ANT_LEF)      $paths(IO_ROOT)/Back_End/lef/tpdn65lpnv2od3_140b/mt_2/9lm/lef/antenna_9lm.lef
set tech(ALL_IO_LEFS)     [concat $tech(IO_LEF) $tech(IO_ANT_LEF)]
set tech(IO_GDS)          $paths(IO_ROOT)/Back_End/gds/tpdn65lpnv2od3_140b/mt_2/9lm/${tech(TSMC_IO_PTRN)}.gds
set paths(IO_LIB_ROOT)    $paths(IO_ROOT)/Front_End/timing_power_noise/NLDM/${tech(TSMC_IO_PTRN)}_200a
set tech(IO_WC_LIB)       $paths(IO_LIB_ROOT)/${tech(TSMC_IO_PTRN)}wc1.lib
set tech(IO_CELLS_VDDCORE_PIN) VDD
set tech(IO_CELLS_GNDCORE_PIN) VSS
set tech(IO_CELLS_VDDIO_PIN)   VDDPST
set tech(IO_CELLS_GNDIO_PIN)   VSSPST
set tech(IO_CELLS_DEPTH) 120.0
set tech(IO_FILLERS) "PFILLER20 PFILLER10 PFILLER5 PFILLER1 PFILLER05 PFILLER0005"
set tech(PAD_TECH)        cup;
set PAD_PTRN              tpbn65v_200a/$tech(PAD_TECH)/9m/9M_6X1Z1U/lef/tpbn65v_9lm;
set tech(BOND_PAD_LEF)    $paths(POND_PAD_ROOT)/lef/${PAD_PTRN}.lef
set tech(BOND_PAD_GDS)    $paths(POND_PAD_ROOT)/gds/${PAD_PTRN}.gds
set tech(BOND_PAD_DEPTH)  88.5
set tech(TEMPERATURE_BC) -40
set tech(TEMPERATURE_TC) 25
set tech(TEMPERATURE_WC) 125
set tech(RVT_SC_PATTERN)  sc${tech(TRACKS)}_${tech(CORE_SITE)}_base_rvt
set tech(DERATES_FILE)    $::env(PD_ENV)/pnr/scripts/derates.tcl
set paths(RVT_SC_ROOT)    $paths(ARM_FE_ROOT)/sc${tech(TRACKS)}_base_rvt/r0p0
set tech(WC_PROC_CRN)  ss
set tech(WC_SUPL_CRN)  1p08v;
set tech(WC_TEMP_CRN)  m40c
set tech(WC_PVT_SC_PTRN)  ${tech(RVT_SC_PATTERN)}_${tech(WC_PROC_CRN)}_typical_max_${tech(WC_SUPL_CRN)}_${tech(WC_TEMP_CRN)}
set tech(WC_PVT_MEM_PTRN) ${tech(WC_PROC_CRN)}_${tech(WC_SUPL_CRN)}_${tech(WC_SUPL_CRN)}_${tech(WC_TEMP_CRN)}
set tech(RVT_SC_LEF)      $paths(RVT_SC_ROOT)/lef/$tech(RVT_SC_PATTERN).lef
set paths(RVT_SC_LIB_ROOT) $paths(RVT_SC_ROOT)/lib-ccs-tn
set tech(RVT_SC_WC_LIB)    $paths(RVT_SC_LIB_ROOT)/$tech(WC_PVT_SC_PTRN).lib_ccs_tn
set paths(QRC_ROOT)       $paths(RVT_SC_ROOT)/voltagestorm
set tech(RVT_SC_WC_QRC)   $paths(QRC_ROOT)/${tech(WC_PVT_SC_PTRN)}.cl/qrcTechFile_RCgen
set tech(RVT_SC_GDS)     $paths(ARM_BE_ROOT)/sc${tech(TRACKS)}_base_rvt/r0p0/gds2/$tech(RVT_SC_PATTERN).gds2
set tech(GDS_LAYER_MAP)  $paths(ARM_BE_ROOT)/arm_tech/r2p0/lef/$tech(METAL_STACK)/tech.map
set design(STD_CELLS_VDD_PIN) VDD
set design(STD_CELLS_GND_PIN) VSS
set tech(ALL_WC_LIBS)    $tech(RVT_SC_WC_LIB)
set tech(ALL_LEFS)       [list $tech(TECH_LEF) $tech(RVT_SC_LEF)]
set tech(ALL_GDS)       [list $tech(RVT_SC_GDS)]
set tech(CELL_TRACK_WIDTH)  0.2
set tech(CORE_SITE_HEIGHT)  [expr $tech(TRACKS) * $tech(CELL_TRACK_WIDTH)]
set tech(CORE_SITE_WIDTH)   0.2
set tech(sync_ff_cells)    {DFFYQ_X1M_A9TR DFFYQ_X2M_A9TR DFFYQ_X3M_A9TR DFFYQ_X4M_A9TR}
set tech(tie_cells)			{TIEHI_X1M_A9TR TIELO_X1M_A9TR}
set tech(FILLER_CELLS)        {FILL1_A9TR FILL2_A9TR FILL4_A9TR FILL8_A9TR FILL16_A9TR}
set tech(FILLER_TIE_CELLS)    {FILLTIE2_A9TR FILLTIE4_A9TR}
set tech(FILLER_CAP_CELLS)    {FILLCAP6_A9TR FILLCAP8_A9TR FILLCAP17_A9TR}
set tech(USABLE_FILLER_CELLS) [concat $tech(FILLER_CELLS) $tech(FILLER_CAP_CELLS)]
set tech(WELL_TAP_MAX_DISTANCE)  20.0
set tech(WELLTAP_CELL)           FILLTIE2_A9TR
set tech(ENDCAP_CELL)           ENDCAPTIE2_A9TR
set tech(ANTENNA_CELL)     ANTENNA2_A9TR
set tech(CLOCK_BUFFERS)   "BUF_X16M_A9TR    BUF_X11M_A9TR    BUF_X6M_A9TR     BUF_X3M_A9TR"
set tech(CLOCK_INVERTERS) "INV_X9M_A9TR     INV_X6M_A9TR     INV_X3M_A9TR     INV_X2M_A9TR"
set tech(CLOCK_GATES)     "POSTICG_X9B_A9TR POSTICG_X6B_A9TR POSTICG_X4B_A9TR POSTICG_X1P4B_A9TR POSTICG_X1B_A9TR"
set tech(HOLD_FIX_CELLS)  "DLY4_X4M_A9TR DLY4_X2M_A9TR DLY4_X1M_A9TR DLY2_X4M_A9TR DLY2_X2M_A9TR DLY2_X1M_A9TR DLY2_X0P5M_A9TR BUF_X16M_A9TR    BUF_X11M_A9TR    BUF_X6M_A9TR     BUF_X3M_A9TR"
set design(MAX_ROUTE_LAYER)                7
set design(MIN_ROUTE_LAYER)                2
set design(CLK_SHIELD) 1
set design(CLK_TOP_TOP_ROUTING_LAYER)      7
set design(CLK_TOP_BOTTOM_ROUTING_LAYER)   6
set design(CLK_TRUNK_TOP_ROUTING_LAYER)    7
set design(CLK_TRUNK_BOTTOM_ROUTING_LAYER) 6
set design(CLK_LEAF_TOP_ROUTING_LAYER)     5
set design(CLK_LEAF_BOTTOM_ROUTING_LAYER)  4
set design(CLK_TOP_MULT)                   3
set design(CLK_TOP_NDR_NO_SHIELD_NAME)     [string cat CTS_NDR_TOP_ $design(CLK_TOP_MULT) "W_" $design(CLK_TOP_MULT) "S"]
set design(CLK_TOP_NDR_WITH_SHIELD_NAME)   [string cat CTS_NDR_TOP_ $design(CLK_TOP_MULT) "W_" [expr $design(CLK_TOP_MULT)-1] "S_SHLD"]
set design(CLK_TOP_NDR_LAYERS)             M${design(CLK_TOP_BOTTOM_ROUTING_LAYER)}:M${design(CLK_TOP_TOP_ROUTING_LAYER)}
set design(CLK_TOP_NDR_VIAS)               VIA${design(CLK_TOP_BOTTOM_ROUTING_LAYER)}:VIA${design(CLK_TOP_TOP_ROUTING_LAYER)}
set design(CLK_TRUNK_MULT)                 2
set design(CLK_TRUNK_NDR_NO_SHIELD_NAME)   [string cat CTS_NDR_TRUNK_ $design(CLK_TRUNK_MULT) "W_" $design(CLK_TRUNK_MULT) "S"]
set design(CLK_TRUNK_NDR_WITH_SHIELD_NAME) [string cat CTS_NDR_TRUNK_ $design(CLK_TRUNK_MULT) "W_" [expr $design(CLK_TRUNK_MULT)-1] "S_SHLD"]
set design(CLK_TRUNK_NDR_LAYERS)           M${design(CLK_TRUNK_BOTTOM_ROUTING_LAYER)}:M${design(CLK_TRUNK_TOP_ROUTING_LAYER)}
set design(CLK_TRUNK_NDR_VIAS)             VIA${design(CLK_TRUNK_BOTTOM_ROUTING_LAYER)}:VIA${design(CLK_TRUNK_TOP_ROUTING_LAYER)}
set tech(MAX_WIRE_LENGTH) 1000
set tech(SDC_DRIVING_CELL)     BUF_X11B_A9TR
set tech(CCOPT_DRIVING_PIN)    $tech(SDC_DRIVING_CELL)/Z
set tech(SDC_LOAD_PIN)         $tech(SDC_DRIVING_CELL)/A
set tech(SDC_IO_DRIVING_CELL)  PRUW0204CDG
set tech(CCOPT_IO_DRIVING_PIN) $tech(SDC_IO_DRIVING_CELL)/C
set tech(SDC_IO_LOAD_PIN)      $tech(SDC_IO_DRIVING_CELL)/PAD
set tech(EXTERNAL_SDC_LOAD)    25;
set design(digital_gnd) VSS
set design(io_gnd)      VSS
set design(all_ground_nets) $design(digital_gnd)
set design(digital_vdd) VDD
set design(io_vdd)      VDDIO
set design(all_power_nets) $design(digital_vdd)
#@ End verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/project_defines.tcl
#@ source $::env(PD_ENV)/pnr/scripts/dut_defines.tcl
#@ Begin verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/dut_defines.tcl (pre)
set design(pnr_scripts)     $::env(PD_ENV)/pnr/scripts
set design(export_dir)        ./export
set design(rpts_dir)          ./rpt
set design(mmmc_view_file)    $::env(PD_ENV)/pnr/scripts/mmmc.tcl
set design(dbs_dir)           $design(export_dir)/dbs
set design(prod_dir)          $design(export_dir)/products
set design(design_root)       $::env(PD_ENV)/src_nl
set design(functional_sdc)    $::env(PD_ENV)/src_nl/uart_pdi_final.sdc
set design(synt_rpts)         $design(rpts_dir)/synt
set design(pnr_rpts)          $design(rpts_dir)/pnr_base
set design(FULLCHIP_OR_MACRO) "MACRO";
set design(CLK_TRUNK_TOP_ROUTING_LAYER)    4
set design(CLK_TRUNK_BOTTOM_ROUTING_LAYER) 3
set design(CLK_LEAF_TOP_ROUTING_LAYER)     3
set design(CLK_LEAF_BOTTOM_ROUTING_LAYER)  2
set design(CLK_TRUNK_NDR_LAYERS)           M${design(CLK_TRUNK_BOTTOM_ROUTING_LAYER)}:M${design(CLK_TRUNK_TOP_ROUTING_LAYER)}
set design(CLK_TRUNK_NDR_VIAS)             VIA${design(CLK_TRUNK_BOTTOM_ROUTING_LAYER)}:VIA${design(CLK_TRUNK_TOP_ROUTING_LAYER)}
set design(MAX_ROUTE_LAYER)  5
set design(CLK_PORT)      clk
set design(CLK_PERIOD)    10.0
set design(CLK_NAME)      clk
set design(INPUT_DELAY)   2.0
set design(OUTPUT_DELAY)  2.0
set design(CLOCK_MAX_TRANSITION)  0.100
set design(CLOCK_MAX_FANOUT)      20
set design(CLOCK_MAX_CAPACITANCE) 0.100
#@ End verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/dut_defines.tcl
source $::env(PD_ENV)/pnr/scripts/procs.tcl -quiet
set_db init_design_uniquify true;
set_multi_cpu_usage -acquire_license 32
set netlist_files [list \
   $::env(PD_ENV)/src_nl/uart_pdi_netlist.v \
]
#@ source $::env(PD_ENV)/pnr/scripts/init.tcl
#@ Begin verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/init.tcl (pre)
enable_metrics -on
enics_start_stage "init_design"
set_db init_ground_nets $design(all_ground_nets)
set_db init_power_nets  $design(all_power_nets)
read_mmmc     $design(mmmc_view_file)
#@ Begin verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/mmmc.tcl (pre)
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
create_timing_condition -name tc_SS_LoV_LoT -library_set ls_SS_LoV_LoT
create_timing_condition -name tc_SS_LoV_HiT -library_set ls_SS_LoV_HiT
create_timing_condition -name tc_FF_HiV_LoT -library_set ls_FF_HiV_LoT
create_timing_condition -name tc_FF_HiV_HiT -library_set ls_FF_HiV_HiT
create_timing_condition -name tc_TT_NoV_NoT -library_set ls_TT_NoV_NoT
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
create_delay_corner -name dc_SS_LoV_HiT_Cworst -timing_condition tc_SS_LoV_HiT -rc_corner rc_SS_LoV_HiT_Cworst
create_delay_corner -name dc_SS_LoV_LoT_Cworst -timing_condition tc_SS_LoV_LoT -rc_corner rc_SS_LoV_LoT_Cworst
create_delay_corner -name dc_FF_HiV_HiT_Cbest  -timing_condition tc_FF_HiV_HiT -rc_corner rc_FF_HiV_HiT_Cbest
create_delay_corner -name dc_FF_HiV_LoT_Cbest  -timing_condition tc_FF_HiV_LoT -rc_corner rc_FF_HiV_LoT_Cbest
create_delay_corner -name dc_TT_NoV_NoT_Cworst -timing_condition tc_TT_NoV_NoT -rc_corner rc_TT_NoV_NoT_Cworst
create_constraint_mode -name cm_FUNC -sdc_files $design(functional_sdc)
create_analysis_view -name av_FUNC_SS_LoV_HiT_setup -delay_corner dc_SS_LoV_HiT_Cworst -constraint_mode cm_FUNC
create_analysis_view -name av_FUNC_SS_LoV_LoT_setup -delay_corner dc_SS_LoV_LoT_Cworst -constraint_mode cm_FUNC
create_analysis_view -name av_FUNC_FF_HiV_HiT_hold  -delay_corner dc_FF_HiV_HiT_Cbest  -constraint_mode cm_FUNC
create_analysis_view -name av_FUNC_FF_HiV_LoT_hold  -delay_corner dc_FF_HiV_LoT_Cbest  -constraint_mode cm_FUNC
create_analysis_view -name av_FUNC_TT_NoV_NoT_hold  -delay_corner dc_TT_NoV_NoT_Cworst -constraint_mode cm_FUNC
set_analysis_view \
    -setup [get_db analysis_views .name -regexp .*setup] \
    -hold  [get_db analysis_views .name -regexp .*hold]
#@ End verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/mmmc.tcl
read_physical -lef $tech(ALL_LEFS)
read_netlist  $netlist_files
if {$design(FULLCHIP_OR_MACRO)=="FULLCHIP"} {...}
init_design
#@ source $design(pnr_scripts)/innovus_settings.tcl
#@ Begin verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/innovus_settings.tcl (pre)
set_preference ShowUnplacedInst 1
set_db design_process_node                $tech(TSMC_PROC_NODE)
set_db timing_analysis_cppr               both
set_db timing_analysis_type               ocv
set_db delaycal_equivalent_waveform_model propagation
set_db si_glitch_enable_report            true
set_db timing_report_fields "timing_point cell arc flags edge fanout load wire_load pin_load transition annotation delay stage_count arrival"
set_db add_endcaps_boundary_tap true
set_db add_endcaps_prefix       ENDCAP
set_db add_endcaps_left_edge    $tech(ENDCAP_CELL)
set_db add_endcaps_right_edge   $tech(ENDCAP_CELL)
set_db  add_well_taps_rule            $tech(WELL_TAP_MAX_DISTANCE)
set_db  add_well_taps_cell            $tech(WELLTAP_CELL)
set_db  add_fillers_cells             $tech(USABLE_FILLER_CELLS)
set_db route_design_antenna_diode_insertion true
set_db route_design_antenna_cell_name       $tech(ANTENNA_CELL)
set_db add_tieoffs_prefix       TIE
set_db add_tieoffs_cells        $tech(tie_cells)
set_db add_tieoffs_max_fanout   20
set_db add_tieoffs_max_distance 20
set_db floorplan_default_blockage_name_prefix FP_BLK
set_db route_early_global_top_routing_layer    $design(MAX_ROUTE_LAYER)
set_db route_early_global_bottom_routing_layer $design(MIN_ROUTE_LAYER)
set_db route_design_top_routing_layer          $design(MAX_ROUTE_LAYER)
set_db route_design_bottom_routing_layer       $design(MIN_ROUTE_LAYER)
set_db assign_pins_top_layer       $design(MAX_ROUTE_LAYER)
set_db assign_pins_bottom_layer    $design(MIN_ROUTE_LAYER)
set_db route_design_strict_honor_route_rule false;
set_db  opt_new_inst_prefix "place_opt_inst_"
set_db  opt_new_net_prefix  "place_opt_net_"
set_db opt_new_inst_prefix "cts_opt_inst_"
set_db opt_new_net_prefix  "cts_opt_net_"
set_db cts_inverter_cells      $tech(CLOCK_INVERTERS)
set_db cts_buffer_cells        $tech(CLOCK_BUFFERS)
set_db cts_clock_gating_cells  $tech(CLOCK_GATES)
if { $design(CLK_SHIELD) == 1 } {
if { $design(FULLCHIP_OR_MACRO) == "FULLCHIP" } {...}
if {[expr $design(CLK_TRUNK_MULT)-1] > 1} {...
} else {
create_route_rule -name $design(CLK_TRUNK_NDR_WITH_SHIELD_NAME)    -width_multiplier   "$design(CLK_TRUNK_NDR_LAYERS) $design(CLK_TRUNK_MULT)"  -min_cut            "$design(CLK_TRUNK_NDR_VIAS)   $design(CLK_TRUNK_MULT)"
}
create_route_type -name clk_trunk -route_rule $design(CLK_TRUNK_NDR_WITH_SHIELD_NAME) -shield_net $design(digital_gnd)  -top_preferred_layer    $design(CLK_TRUNK_TOP_ROUTING_LAYER)  -bottom_preferred_layer $design(CLK_TRUNK_BOTTOM_ROUTING_LAYER)
}
if { $design(FULLCHIP_OR_MACRO) == "FULLCHIP" } {...}
set_db cts_route_type_trunk clk_trunk
set_db route_design_with_via_in_pin true;
set_db opt_new_inst_prefix "route_opt_inst_"
set_db opt_new_net_prefix  "route_opt_net_"
set_db opt_fix_fanout_load    true
set_db opt_fix_hold_verbose   true
set_db opt_fix_hold_lib_cells $tech(HOLD_FIX_CELLS)
#@ End verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/innovus_settings.tcl
enics_default_cost_groups
if { [info exists tech(DERATES_FILE)] } {
reset_timing_derate
#@ source $tech(DERATES_FILE)
#@ Begin verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/derates.tcl (pre)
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
#@ End verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/derates.tcl
}
connect_global_net $design(digital_vdd) -type pgpin -override -pin $design(STD_CELLS_VDD_PIN) -verbose -inst *
connect_global_net $design(digital_vdd) -type pgpin -all      -pin $design(STD_CELLS_VDD_PIN) -verbose
connect_global_net $design(digital_gnd) -type pgpin -override -pin $design(STD_CELLS_GND_PIN) -verbose -inst *
connect_global_net $design(digital_gnd) -type pgpin -all      -pin $design(STD_CELLS_GND_PIN) -verbose
connect_global_net $design(digital_vdd) -type tiehi -pin $design(STD_CELLS_VDD_PIN) -all -verbose
connect_global_net $design(digital_gnd) -type tielo -pin $design(STD_CELLS_GND_PIN) -all -verbose
if {$design(FULLCHIP_OR_MACRO)=="FULLCHIP"} {...}
set_interactive_constraint_modes [all_constraint_modes -active]
reset_ideal_network [get_ports *]
reset_ideal_network [get_nets  -hier *]
set_interactive_constraint_modes {}
if { [info exists design(dont_use_file)] } {...
} else {
puts "--- No dont_use_file defined"
}
if { [file exists $design(pnr_scripts)/post_init.tcl] } {
puts "Sourcing post_init.tcl"
#@ source $design(pnr_scripts)/post_init.tcl
#@ Begin verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/post_init.tcl (pre)
set vert_ports_metals {M2};
set vert_ports_pitch_x $tech(CORE_SITE_WIDTH);
foreach m $vert_ports_metals {
    lappend vert_ports_pitch_x [get_db [get_db layers $m] .pitch_x]
}
set hor_ports_metals {M3};
set hor_ports_pitch_y $tech(CORE_SITE_HEIGHT);
foreach m $hor_ports_metals {
    lappend hor_ports_pitch_y [get_db [get_db layers $m] .pitch_y]
}
set core_width  [round_to_grid [lcm_lst $vert_ports_pitch_x] 280]
set core_height [round_to_grid [lcm_lst $hor_ports_pitch_y] 280]
set x_margin    [round_to_grid [lcm_lst $vert_ports_pitch_x] [expr 3 * $tech(CORE_SITE_HEIGHT)] down]
set y_margin    [round_to_grid [lcm_lst $hor_ports_pitch_y] [expr 3 * $tech(CORE_SITE_HEIGHT)]]
create_floorplan -core_size [list $core_width $core_height $x_margin $y_margin $x_margin $y_margin] -core_margins_by die -flip s
add_rings -type core_rings -follow core \
    -nets "$design(digital_vdd) $design(digital_gnd)" \
    -layer {top M1 bottom M1 left M2 right M2} \
    -width {top 2.1 bottom 2.1 left 2.4 right 2.4} \
    -spacing 0.5 -offset {top 0.65 bottom 0.65 left 0.0 right 0.0}
deselect_obj -all
select_routes -shapes ring
foreach sroute_el [get_db selected] {
   set net   [get_db $sroute_el .net.base_name]
   set layer [get_db $sroute_el .layer.name]
   set rect  [get_db $sroute_el .rect]
   create_pg_pin -net $net -name $net -geometry "$layer [join $rect]" -dir undefined
}
#@ End verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/post_init.tcl
}
#@ End verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/init.tcl
#@ End verbose source /home/dagagil/Desktop/Projects/UART/pnr_ws/pnr/scripts/run_pnr_flow.tcl
