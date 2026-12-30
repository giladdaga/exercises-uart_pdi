
# global paths tech design runtype clocks
set PROJNAME "uart_pdi"

#############################
## Technology definitions: ##
#############################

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


##,------
##| I/Os:
##`------
# NOTE: Need to verify if these are the correct I/Os
set tech(TSMC_IO_PTRN)    tpdn65lpnv2od3
# set tech(IO_LEF)          $paths(IO_ROOT)/Back_End/lef/tpdn65lpnv2od3_140b/mt_2/9lm/lef/${tech(TSMC_IO_PTRN)}_9lm.lef
set tech(IO_LEF)          /project/generic/users/slavay/ws/arm65_flow/ios/tpdn65lpnv2od3_9lm_myfix.lef
set tech(IO_ANT_LEF)      $paths(IO_ROOT)/Back_End/lef/tpdn65lpnv2od3_140b/mt_2/9lm/lef/antenna_9lm.lef
set tech(ALL_IO_LEFS)     [concat $tech(IO_LEF) $tech(IO_ANT_LEF)]
set tech(IO_GDS)          $paths(IO_ROOT)/Back_End/gds/tpdn65lpnv2od3_140b/mt_2/9lm/${tech(TSMC_IO_PTRN)}.gds
set paths(IO_LIB_ROOT)    $paths(IO_ROOT)/Front_End/timing_power_noise/NLDM/${tech(TSMC_IO_PTRN)}_200a
set tech(IO_WC_LIB)       $paths(IO_LIB_ROOT)/${tech(TSMC_IO_PTRN)}wc1.lib

# PG pins:
set tech(IO_CELLS_VDDCORE_PIN) VDD
set tech(IO_CELLS_GNDCORE_PIN) VSS
set tech(IO_CELLS_VDDIO_PIN)   VDDPST
set tech(IO_CELLS_GNDIO_PIN)   VSSPST

# I/O cell depth:
set tech(IO_CELLS_DEPTH) 120.0

# Others:
set tech(IO_FILLERS) "PFILLER20 PFILLER10 PFILLER5 PFILLER1 PFILLER05 PFILLER0005"

##,-------------------
##| Wire bonding PADs:
##`-------------------
set tech(PAD_TECH)        cup;  # or wb
set PAD_PTRN              tpbn65v_200a/$tech(PAD_TECH)/9m/9M_6X1Z1U/lef/tpbn65v_9lm; # 6X1Z1U is what iMEC support
set tech(BOND_PAD_LEF)    $paths(POND_PAD_ROOT)/lef/${PAD_PTRN}.lef
set tech(BOND_PAD_GDS)    $paths(POND_PAD_ROOT)/gds/${PAD_PTRN}.gds
set tech(BOND_PAD_DEPTH)  88.5

# Temperatures for Corners:
set tech(TEMPERATURE_BC) -40
set tech(TEMPERATURE_TC) 25
set tech(TEMPERATURE_WC) 125

##,----------------
##| Standard cells:
##`----------------
set tech(RVT_SC_PATTERN)  sc${tech(TRACKS)}_${tech(CORE_SITE)}_base_rvt
set tech(DERATES_FILE)    $::env(PD_ENV)/pnr/scripts/derates.tcl
set paths(RVT_SC_ROOT)    $paths(ARM_FE_ROOT)/sc${tech(TRACKS)}_base_rvt/r0p0

# Default WC corner definitions (if no MMMC):
set tech(WC_PROC_CRN)  ss
set tech(WC_SUPL_CRN)  1p08v;    # 1.2[V] - 10%
set tech(WC_TEMP_CRN)  m40c
set tech(WC_PVT_SC_PTRN)  ${tech(RVT_SC_PATTERN)}_${tech(WC_PROC_CRN)}_typical_max_${tech(WC_SUPL_CRN)}_${tech(WC_TEMP_CRN)}
set tech(WC_PVT_MEM_PTRN) ${tech(WC_PROC_CRN)}_${tech(WC_SUPL_CRN)}_${tech(WC_SUPL_CRN)}_${tech(WC_TEMP_CRN)}

# LEF:
set tech(RVT_SC_LEF)      $paths(RVT_SC_ROOT)/lef/$tech(RVT_SC_PATTERN).lef

# LIB:
#set paths(RVT_SC_LIB_ROOT) $paths(RVT_SC_ROOT)/lib-ecsm-t
#set tech(RVT_SC_WC_LIB)    $paths(RVT_SC_LIB_ROOT)/$tech(WC_PVT_SC_PTRN).lib_ecsm_t
set paths(RVT_SC_LIB_ROOT) $paths(RVT_SC_ROOT)/lib-ccs-tn
set tech(RVT_SC_WC_LIB)    $paths(RVT_SC_LIB_ROOT)/$tech(WC_PVT_SC_PTRN).lib_ccs_tn

# QRC:
set paths(QRC_ROOT)       $paths(RVT_SC_ROOT)/voltagestorm
set tech(RVT_SC_WC_QRC)   $paths(QRC_ROOT)/${tech(WC_PVT_SC_PTRN)}.cl/qrcTechFile_RCgen

# GDS:
set tech(RVT_SC_GDS)     $paths(ARM_BE_ROOT)/sc${tech(TRACKS)}_base_rvt/r0p0/gds2/$tech(RVT_SC_PATTERN).gds2
set tech(GDS_LAYER_MAP)  $paths(ARM_BE_ROOT)/arm_tech/r2p0/lef/$tech(METAL_STACK)/tech.map

# P/G pins:
set design(STD_CELLS_VDD_PIN) VDD
set design(STD_CELLS_GND_PIN) VSS

# Basic set of WC .lib files:
set tech(ALL_WC_LIBS)    $tech(RVT_SC_WC_LIB)

# Basic complete set of LEF files:
set tech(ALL_LEFS)       [list $tech(TECH_LEF) $tech(RVT_SC_LEF)]

# Basic complete set of GDS files:
set tech(ALL_GDS)       [list $tech(RVT_SC_GDS)]

# Fundamental geometries:
set tech(CELL_TRACK_WIDTH)  0.2
set tech(CORE_SITE_HEIGHT)  [expr $tech(TRACKS) * $tech(CELL_TRACK_WIDTH)]
set tech(CORE_SITE_WIDTH)   0.2

# Synchronizer FF cells:
set tech(sync_ff_cells)    {DFFYQ_X1M_A9TR DFFYQ_X2M_A9TR DFFYQ_X3M_A9TR DFFYQ_X4M_A9TR}

# Tie cells:
set tech(tie_cells)			{TIEHI_X1M_A9TR TIELO_X1M_A9TR}

# Filler cells:
set tech(FILLER_CELLS)        {FILL1_A9TR FILL2_A9TR FILL4_A9TR FILL8_A9TR FILL16_A9TR}
set tech(FILLER_TIE_CELLS)    {FILLTIE2_A9TR FILLTIE4_A9TR}
set tech(FILLER_CAP_CELLS)    {FILLCAP6_A9TR FILLCAP8_A9TR FILLCAP17_A9TR}
set tech(USABLE_FILLER_CELLS) [concat $tech(FILLER_CELLS) $tech(FILLER_CAP_CELLS)]

# Well taps:
set tech(WELL_TAP_MAX_DISTANCE)  20.0

set tech(WELLTAP_CELL)           FILLTIE2_A9TR
# set tech(WELLTAP_CELL)           WELLANTENNATIEPW2_A9TR

# Endcaps:
set tech(ENDCAP_CELL)           ENDCAPTIE2_A9TR

# Antenna:
set tech(ANTENNA_CELL)     ANTENNA2_A9TR

set tech(CLOCK_BUFFERS)   "BUF_X16M_A9TR    BUF_X11M_A9TR    BUF_X6M_A9TR     BUF_X3M_A9TR"
set tech(CLOCK_INVERTERS) "INV_X9M_A9TR     INV_X6M_A9TR     INV_X3M_A9TR     INV_X2M_A9TR"
set tech(CLOCK_GATES)     "POSTICG_X9B_A9TR POSTICG_X6B_A9TR POSTICG_X4B_A9TR POSTICG_X1P4B_A9TR POSTICG_X1B_A9TR"

# set tech(HOLD_FIX_CELLS)  "DLY4_X4M_A9TR DLY4_X2M_A9TR DLY4_X1M_A9TR DLY2_X4M_A9TR DLY2_X2M_A9TR DLY2_X1M_A9TR DLY2_X0P5M_A9TR"
set tech(HOLD_FIX_CELLS)  "DLY4_X4M_A9TR DLY4_X2M_A9TR DLY4_X1M_A9TR DLY2_X4M_A9TR DLY2_X2M_A9TR DLY2_X1M_A9TR DLY2_X0P5M_A9TR BUF_X16M_A9TR    BUF_X11M_A9TR    BUF_X6M_A9TR     BUF_X3M_A9TR"


##############################
## Default routing defines: ##
##############################

# NOTES:
# (1) The process includes 8 ordinary metals + 1 inapplicable thick metal + 1 RDL layer
# (2) Due to ARM vs. TSMC metal stacks (we have) incompatibility, the 8th layer is also unusable
# (3) M6 & M7 used for power mesh (if applicable)
set design(MAX_ROUTE_LAYER)                7
set design(MIN_ROUTE_LAYER)                2


## Default clock defines:
set design(CLK_SHIELD) 1
set design(CLK_TOP_TOP_ROUTING_LAYER)      7
set design(CLK_TOP_BOTTOM_ROUTING_LAYER)   6
set design(CLK_TRUNK_TOP_ROUTING_LAYER)    7
set design(CLK_TRUNK_BOTTOM_ROUTING_LAYER) 6
set design(CLK_LEAF_TOP_ROUTING_LAYER)     5
set design(CLK_LEAF_BOTTOM_ROUTING_LAYER)  4

# Default routing defines of Non-Default Rules (NDRs):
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

# Long wires limit:
set tech(MAX_WIRE_LENGTH) 1000


##############################
## SDC default definitions: ##
##############################
set tech(SDC_DRIVING_CELL)     BUF_X11B_A9TR
set tech(CCOPT_DRIVING_PIN)    $tech(SDC_DRIVING_CELL)/Z
set tech(SDC_LOAD_PIN)         $tech(SDC_DRIVING_CELL)/A

set tech(SDC_IO_DRIVING_CELL)  PRUW0204CDG
set tech(CCOPT_IO_DRIVING_PIN) $tech(SDC_IO_DRIVING_CELL)/C
set tech(SDC_IO_LOAD_PIN)      $tech(SDC_IO_DRIVING_CELL)/PAD

set tech(EXTERNAL_SDC_LOAD)    25; # 25pF for 1216 digital I/O cells

#############################################
#       Global Nets
#############################################
set design(digital_gnd) VSS
set design(io_gnd)      VSS
set design(all_ground_nets) $design(digital_gnd)
set design(digital_vdd) VDD
set design(io_vdd)      VDDIO
set design(all_power_nets) $design(digital_vdd)
