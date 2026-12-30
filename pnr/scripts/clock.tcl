
# More subtle fanout on CTS nets:
set_db cts_max_fanout 20

############################################
# Clock Tree Synthesis
############################################

opt_design -pre_cts -drv

clock_opt_design

#enics_create_stage_reports -save_db yes
#suspend
# --------------------
# Post CTS Hold Fixing
# --------------------

opt_design -post_cts -hold
opt_design -post_cts -drv





