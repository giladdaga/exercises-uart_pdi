
enable_metrics -on
enics_start_stage "init_design"

##,------------
##| Global Nets
##`------------
set_db init_ground_nets $design(all_ground_nets)
set_db init_power_nets  $design(all_power_nets)

read_mmmc     $design(mmmc_view_file)
read_physical -lef $tech(ALL_LEFS)

read_netlist  $netlist_files



# IO File:
if {$design(FULLCHIP_OR_MACRO)=="FULLCHIP"} { read_io_file $design(io_file) }

init_design

# Apply Innovus flow settings, after the design was initialized:
source $design(pnr_scripts)/innovus_settings.tcl

# Create cost groups
enics_default_cost_groups

##,----------------------
##| Apply timing derates:
##`----------------------
if { [info exists tech(DERATES_FILE)] } {
    # IMPORTANT: derates are additive, thus reset is a MUST
    reset_timing_derate
    source $tech(DERATES_FILE)
}


##,------------------------
##| Global net connections
##`------------------------
connect_global_net $design(digital_vdd) -type pgpin -override -pin $design(STD_CELLS_VDD_PIN) -verbose -inst *
connect_global_net $design(digital_vdd) -type pgpin -all      -pin $design(STD_CELLS_VDD_PIN) -verbose
connect_global_net $design(digital_gnd) -type pgpin -override -pin $design(STD_CELLS_GND_PIN) -verbose -inst *
connect_global_net $design(digital_gnd) -type pgpin -all      -pin $design(STD_CELLS_GND_PIN) -verbose

# Connect tie cells:
connect_global_net $design(digital_vdd) -type tiehi -pin $design(STD_CELLS_VDD_PIN) -all -verbose
connect_global_net $design(digital_gnd) -type tielo -pin $design(STD_CELLS_GND_PIN) -all -verbose

if {$design(FULLCHIP_OR_MACRO)=="FULLCHIP"} {
    # Connect pads to IO and CORE voltages
    # -netlist_override is needed, since GENUS connects these pins to UNCONNECTED during synthesis
    connect_global_net $design(io_vdd)      -pin $tech(IO_CELLS_VDDCORE_PIN) -hinst $design(IO_MODULE) -netlist_override -verbose
    connect_global_net $design(io_gnd)      -pin $tech(IO_CELLS_VSSCORE_PIN) -hinst $design(IO_MODULE) -netlist_override -verbose
    connect_global_net $design(digital_vdd) -pin $tech(IO_CELLS_VDDIO_PIN)   -hinst $design(IO_MODULE) -netlist_override -verbose
    connect_global_net $design(digital_gnd) -pin $tech(IO_CELLS_VSSIO_PIN)   -hinst $design(IO_MODULE) -netlist_override -verbose
}

set_interactive_constraint_modes [all_constraint_modes -active]
reset_ideal_network [get_ports *]
reset_ideal_network [get_nets  -hier *]
set_interactive_constraint_modes {}

##,---------------------------------------------
##| Import list of not usable cells (if exists):
##`---------------------------------------------
if { [info exists design(dont_use_file)] } {
    if { [file exists $design(dont_use_file)] } {
        puts "--- Reading dont_use_file $design(dont_use_file)"
        source $design(dont_use_file)
    } else {puts "--- No dont_use_file found: $design(dont_use_file)"}
} else {puts "--- No dont_use_file defined"}


####################################################################
## Post initialization adjustments, e.g. floorplan customization: ##
####################################################################
if { [file exists $design(pnr_scripts)/post_init.tcl] } {
    puts "Sourcing post_init.tcl"
    source $design(pnr_scripts)/post_init.tcl
}

# time_design -pre_place -report_dir $design(pnr_reports) -report_prefix preplace
# check_legacy_design -all -no_html -out_file $design(pnr_reports)/init_check_design_all.rpt
# check_timing -verbose
