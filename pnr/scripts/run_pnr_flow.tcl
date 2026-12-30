
# INVOKE BY:
# setenv PD_ENV /project/test_project/users/$USER/ws/shifman_pnr_ref
# cd $PD_ENV/workdir
# cp /project/nisim/icm/workspaces/shifmay1_nisim_initial_6/sv-netlist/iadc_loopdig_top_config/netlist/netlist.v ../src_nl/loopdig.v
# \rm innovus.* ; qrun innovus -stylus -no_gui -file $PD_ENV/pnr/scripts/run_pnr_flow.tcl

#-----------------------------------------------------------------------------------------


set design(TOPLEVEL) uart_pdi

source $::env(PD_ENV)/pnr/scripts/project_defines.tcl

source $::env(PD_ENV)/pnr/scripts/dut_defines.tcl

source $::env(PD_ENV)/pnr/scripts/procs.tcl -quiet

set_db init_design_uniquify true; # MUST be set before any design loaded!!!

set_multi_cpu_usage -acquire_license 32

set netlist_files [list \
   $::env(PD_ENV)/pnr/src_nl/uart_pdi_netlist.v \
]


source $::env(PD_ENV)/pnr/scripts/init.tcl

# wavePro imply same corner worst setup view is applies to all early,late and sdf min,max
 
set_analysis_view -setup [get_db analysis_views av_FUNC_SS_LoV_HiT_setup] -hold  [get_db analysis_views av_FUNC_FF_HiV_LoT_hold]    

write_db pnr_post_init_db       
source $::env(PD_ENV)/pnr/scripts/place.tcl
write_db pnr_post_place_db 
source $::env(PD_ENV)/pnr/scripts/clock.tcl
write_db pnr_post_clock_db 
source $::env(PD_ENV)/pnr/scripts/route.tcl
write_db pnr_post_route_db
# set_db timing_analysis_type  ocv
source $::env(PD_ENV)/pnr/scripts/opt.tcl
write_db pnr_post_opt_db

# delete_empty_hinsts ESSENTIAL FOR LVS
delete_empty_hinsts


# update_names -module -prefix "ref_"

write_netlist uart_pdi_nl.v
write_sdf uart_pdi_nl.sdf

check_process_antenna
write_lef_abstract uart_pdi.lef -stripe_pins -pg_pin_layers {M1 M2 M4} -extract_block_pg_pin_layers {M1 M2 M3 M4} -top_layer M5


set_analysis_view -setup av_FUNC_SS_LoV_HiT_setup -hold av_FUNC_SS_LoV_HiT_setup
write_timing_model -view av_FUNC_SS_LoV_HiT_setup uart_pdi_av_FUNC_SS_LoV_HiT_setup.lib

set_analysis_view -setup av_FUNC_FF_HiV_LoT_hold -hold av_FUNC_FF_HiV_LoT_hold
write_timing_model -view av_FUNC_FF_HiV_LoT_hold uart_pdi_av_FUNC_FF_HiV_LoT_hold.lib

# For DRC LVS (GDS write_stream deferred until armtsmc65 access to ARM_BE is granted)
# set_db write_stream_text_size 0.04;   # Set the fonts to be much smaller than the default
# write_stream "../outputs/uart_pdi.gds.gz" -merge $tech(ALL_GDS) -mode NOFILL -map_file $tech(GDS_LAYER_MAP) -unit 1000;

write_netlist "../outputs/uart_pdi_for_lvs.v" -phys -exclude_leaf_cells

exit



