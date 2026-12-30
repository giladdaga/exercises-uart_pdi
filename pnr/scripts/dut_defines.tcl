
######################################
## Incremental technology pointers: ##
######################################
# set paths(MEMS_ROOT)      /project/generic/users/slavay/ws/mems
# set design(USED_MEMS)     ARM_2PRF_5X32_MEM


set design(pnr_scripts)     $::env(PD_ENV)/pnr/scripts

#############################################
#       Files and Paths
#############################################
set design(export_dir)        ./export
set design(rpts_dir)          ./rpt
set design(mmmc_view_file)    $::env(PD_ENV)/pnr/scripts/mmmc.tcl
set design(dbs_dir)           $design(export_dir)/dbs
set design(prod_dir)          $design(export_dir)/products


# NOTE: Standard cells memory:
set design(design_root)       $::env(PD_ENV)/pnr/src_nl

set design(functional_sdc)    $::env(PD_ENV)/pnr/src_nl/uart_pdi_final.sdc
set design(synt_rpts)         $design(rpts_dir)/synt
set design(pnr_rpts)          $design(rpts_dir)/pnr_base


# Hierarchy
set design(FULLCHIP_OR_MACRO) "MACRO"; #FULLCHIP includes IO Ring


##############################################################################
## INFO: PnR definitions (potentially overriding project's default values): ##
##############################################################################

##,-----------
##| Placement:
##`-----------

##,-------
##| Clock:
##`-------
set design(CLK_TRUNK_TOP_ROUTING_LAYER)    4
set design(CLK_TRUNK_BOTTOM_ROUTING_LAYER) 3
set design(CLK_LEAF_TOP_ROUTING_LAYER)     3
set design(CLK_LEAF_BOTTOM_ROUTING_LAYER)  2

set design(CLK_TRUNK_NDR_LAYERS)           M${design(CLK_TRUNK_BOTTOM_ROUTING_LAYER)}:M${design(CLK_TRUNK_TOP_ROUTING_LAYER)}
set design(CLK_TRUNK_NDR_VIAS)             VIA${design(CLK_TRUNK_BOTTOM_ROUTING_LAYER)}:VIA${design(CLK_TRUNK_TOP_ROUTING_LAYER)}

##,-------
##| Route:
##`-------
set design(MAX_ROUTE_LAYER)  5


# Hierarchy:
set design(CLK_PORT)      clk

# Constraints:
set design(CLK_PERIOD)    10.0
set design(CLK_NAME)      clk
set design(INPUT_DELAY)   2.0
set design(OUTPUT_DELAY)  2.0

set design(CLOCK_MAX_TRANSITION)  0.100
set design(CLOCK_MAX_FANOUT)      20
set design(CLOCK_MAX_CAPACITANCE) 0.100
