
# Optional Views:
# av_FUNC_SS_LoV_HiT_setup
# av_FUNC_SS_LoV_LoT_setup
# av_FUNC_FF_HiV_HiT_hold 
# av_FUNC_FF_HiV_LoT_hold 
# av_FUNC_TT_NoV_NoT_hold 


proc check_timing_case {clkPer  corner} {
 
 set_interactive_constraint_modes  cm_FUNC
 set ViewName $corner  

 create_clock -name clk_virt -period $clkPer
 create_clock -period $clkPer clk

 set_db timing_analysis_type  best_case_worst_case
  
 set_analysis_view -setup [get_db analysis_views $ViewName] -hold  [get_db analysis_views $ViewName]
 set timing_fields {timing_point arc edge cell fanout load transition delay arrival}

 report_timing -fields $timing_fields -from [all_registers] -to [all_registers] -early -view $ViewName -nworst 1  -path_type full_clock > ${corner}_early${clkPer}.rpt
 report_timing -fields $timing_fields -from [all_registers] -to [all_registers] -late  -view $ViewName -nworst 1  -path_type full_clock > ${corner}_late${clkPer}.rpt
}

proc check_timing_ss {clkPer} {
   check_timing_case $clkPer  av_FUNC_SS_LoV_HiT_setup
}