file mkdir reports outputs logs

# 1. Technology library
set_db init_lib_search_path {/tech/tsmc/65LP/dig_libs/ARM_FEONLY/arm/tsmc/cln65lp/sc12_base_rvt/r0p0/lib}
read_libs {sc12_cln65lp_base_rvt_ss_typical_max_0p90v_125c.lib}

# 2. Read RTL (SystemVerilog)
read_hdl -sv {
    FIFO/FIFO.sv
    serializer/serializer.sv
    deserializer/deserializer.sv
    uart_pdi_control.sv
    uart_pdi.sv
}

# 3. Elaborate & check
elaborate uart_pdi
check_design -unresolved

# 4. Constraints
read_sdc synthesis/constraints.sdc

# 5. Synthesize (generic -> tech map -> optimize)
set_db syn_generic_effort medium
set_db syn_map_effort medium
set_db syn_opt_effort medium

syn_generic
syn_map
syn_opt

# 6. Reports
report_timing -nworst 10 > reports/timing.rpt
report_area              > reports/area.rpt
report_gates             > reports/gates.rpt
report_power             > reports/power.rpt

# 7. Gate-level netlist & final SDC
write_hdl > outputs/uart_pdi_netlist.v
write_sdc > outputs/uart_pdi_final.sdc

exit