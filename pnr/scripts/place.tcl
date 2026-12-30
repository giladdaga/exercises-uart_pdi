
# Add left/right boundary cells:
add_endcaps

# Add Well Taps: (not needed here, already exists in post_init.tcl)
# add_well_taps -cell $tech(WELLTAP_CELL) -checker_board -prefix BOUNDARY \
#     -cell_interval [expr 2 * $tech(WELL_TAP_MAX_DISTANCE)]
# check_well_taps -max_distance $tech(WELL_TAP_MAX_DISTANCE)


# Block areas under M2 vertical power stripes for placement --> result in DRCs:
deselect_obj -all
select_routes -shapes stripe -layer M2
set boxes_to_plc_block [get_db selected .rect]
deselect_obj -all

set lateral_margin 0.1
foreach box $boxes_to_plc_block {
    set plc_blk_box [grow_box $box $lateral_margin $lateral_margin 0 0]
    create_place_blockage -area $plc_blk_box -name plc_blk_under_m2_pwr_stripes
}

place_opt_design -report_dir $design(rpts_dir)/placement/place_opt_design
# place_design -no_pre_place_opt
# place_opt_design 



# Add tie-offs:
add_tieoffs
#suspend
#enics_create_stage_reports -save_db yes
