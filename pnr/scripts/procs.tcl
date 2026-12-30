
set runtype pnr

##################################################
#       enics_message
#       -------------
#  This is a command for printing messages to the screen and log file
#  Importance high will print a bold message
#  Importance standard will print an underlined message
#  Importance low (default) will print a one line message
##################################################
proc enics_message {msg {importance low}} {
    set enics_message "ENICSINFO: $msg"
    set message_length [string length $enics_message]

    if {$importance=="high"} {
        puts [string repeat "*" [expr 10+$message_length]]
        puts [string repeat "*" [expr 10+$message_length]]
        puts "**   $enics_message   **"
        puts [string repeat "*" [expr 10+$message_length]]
        puts [string repeat "*" [expr 10+$message_length]]
    } elseif {$importance=="medium"} {
        puts ""
        puts "$enics_message"
        puts [string repeat "-" $message_length]
    } elseif {$importance=="low"} {
        puts "$enics_message"
    } else {
        puts "ENICSINFO: WARNING - Incorrect usage of proc enics_message"
        puts "ENICSINFO: Correct usage:enics_message <message> high|medium|low"
    }
}

##################################################
#       enics_reload_scripts
#       --------------------
#  Reloads the defines and procedures
##################################################
proc enics_reload_scripts {} {
    global design env
    # Load general procedures
    source $env(FE)/$design(TOPLEVEL)/scripts/procs.tcl -quiet
    # Load the specific definitions for this project & the DUT:
    source $env(COMMON)/project_defines.tcl -quiet
    source $env(COMMON)/$design(TOPLEVEL)/dut.defines -quiet
}

##################################################
#       enics_default_cost_groups
#       -------------------------
#  Defines default cost groups:
#  reg2reg, in2reg, reg2out, in2out
##################################################
proc enics_default_cost_groups {{is_mmmc 0}} {
    global runtype design
    set design(cost_groups) {}
    if {$runtype == "synt"} {
        set setup_views [get_db [get_db analysis_views -if .is_setup] .name]

        # reg2reg
        define_cost_group -name reg2reg -design $design(TOPLEVEL)
        if { $is_mmmc == 1 } {
            foreach view $setup_views {
                path_group -from [all_registers] -to [all_registers] -group reg2reg -name reg2reg -view $view
            }
        } else {path_group -from [all_registers] -to [all_registers] -group reg2reg -name reg2reg}
        lappend design(cost_groups) "reg2reg"

        # in2reg
        define_cost_group -name in2reg -design $design(TOPLEVEL)
        if { $is_mmmc == 1 } {
            foreach view $setup_views {
                path_group -from [all_inputs]  -to [all_registers] -group in2reg -name in2reg -view $view
            }
        } else {path_group -from [all_inputs]  -to [all_registers] -group in2reg -name in2reg}
        lappend design(cost_groups) "in2reg"

        # reg2out
        define_cost_group -name reg2out -design $design(TOPLEVEL)
        if { $is_mmmc == 1 } {
            foreach view $setup_views {
                path_group -from [all_registers] -to [all_outputs] -group reg2out -name reg2out -view $view
            }
        } else {path_group -from [all_registers] -to [all_outputs] -group reg2out -name reg2out}
        lappend design(cost_groups) "reg2out"

        # in2out
        define_cost_group -name in2out -design $design(TOPLEVEL)
        if { $is_mmmc == 1 } {
            foreach view $setup_views {
                path_group -from [all_inputs]  -to [all_outputs] -group in2out -name in2out -view $view
            }
        } else {path_group -from [all_inputs]  -to [all_outputs] -group in2out -name in2out}
        lappend design(cost_groups) "in2out"

    } elseif {$runtype == "pnr"} {
        create_basic_path_groups -expanded
        foreach_in_collection pg [get_path_groups] { lappend design(cost_groups) [get_db $pg .name] }
    }
}


##################################################
#       enics_start_stage
#       -----------------
#  Starts a new stage in the flow sets the
#  this_run(stage) variable also saves starting
#  time of the stage
##################################################
proc enics_start_stage {stage} {
    global design this_run

    if {$stage == ""} {
        enics_message "You have to define a stage for using the enics_start_stage procedure"
        return
    }

    set this_run(stage) $stage
    enics_message "Starting stage $stage" high
    push_snapshot_stack

    # Saving and printing the start time for the stage
    set systemTime    [clock seconds]
    set formattedTime [clock format $systemTime -format %H:%M]
    set formattedDate [clock format $systemTime -format %d/%m/%Y]
    set stageTime     "[clock format $systemTime -format %Y%m%d]_[clock format $systemTime -format %H%M%S]"
    enics_message "Current time is: $formattedDate $formattedTime"
    set this_run($stage) $systemTime

    # Printing run details for the starting stage
    if {$stage == "start"} {
        enics_message "This session is running on Hostname : [info hostname]"
        enics_message "The log file is [get_db / .log_file] and the command file is [get_db / .cmd_file]"
    } elseif {$stage == "floorplan"} {
        gui_set_draw_view fplan
    } elseif {$stage == "placement"} {
        gui_set_draw_view place
    }
    enics_message "----------------------------------"
} ; # END enics_start_stage


##################################################
#       enics_report_timing
#       -------------------
#  Reports timing and saves it in the appropriate directory
##################################################
proc enics_report_timing {{reports_path "../reports/"} } {
    global design this_run runtype
    # if {$runtype != "synt"} {
    #     set_db timing_report_fields \
    #         "timing_point cell arc edge fanout load pin_load transition delay arrival"
    # } else {
    #     set_db timing_report_fields \
    #         "timing_point cell arc edge fanout load transition annotation delay arrival"
    # }
    #set timing_report_enable_auto_column_width  true
    #set_table_style -nosplit -no_frame_fix_width    report_timing
    foreach cg $design(cost_groups) {
        report_timing -group [get_db cost_groups -match $cg] \
            > "${reports_path}/$this_run(stage)/${cg}.timing.rpt"
    }
}




##################################################
#       enics_create_stage_reports
#       --------------------------
#  Creates all the appropriate reports for the
#   current design stage
##################################################
proc enics_create_stage_reports {{args ""} } {
    global design this_run
    array set options " -save_db yes \
                        -report_timing yes \
                        -check_drc no \
                        -check_connectivity no \
                        -check_design yes \
                        -pop_snapshot no \
                        -help 0"

    set help_string "USAGE: enics_create_stage_reports -save_db yes/no \n \
            -report_timing yes/no  -check_drc yes/no -check_connectivity yes/no \n \
            -check_design yes/no -help"


    while {[llength $args]} {
        switch -glob -- [lindex $args 0] {
            -*db*     {set args [lassign $args - options(-save_db)]}
            -*timing*  {set args [lassign $args - options(-report_timing)]}
            -*drc*     {set args [lassign $args - options(-check_drc)]}
            -*conn*    {set args [lassign $args - options(-check_connectivity)]}
            -pop_snapshot    {set args [lassign $args - options(-pop_snapshot)]}
            -check_design    {set args [lassign $args - options(-check_design)]}
            -help      {set options(-help) 1 ; set args [lrange $args 1 end]}
            default break
        }
    }
    # For debug
    puts [array get options]
    if {$options(-help)} {
        puts $help_string
    } else {

        enics_message "Starting to create reports for stage: $this_run(stage)" medium
        set rpt_dir $design(rpts_dir)/$this_run(stage)
        enics_message "Reports directory is: $rpt_dir "
        set export_dir $design(export_dir)/$this_run(stage); #pay attention not to add a slash / in the variable!!! (stupid bug)
        enics_message "Export directory is: $export_dir "
        exec mkdir -pv $rpt_dir
        exec mkdir -pv $export_dir

        ####################################
        ####      Standard Options      ####
        ####################################
        if {$options(-report_timing) == "yes"} {
            enics_message "Reporting Timing"
            report_timing > $rpt_dir/report_timing.rpt
        }
        if {$options(-check_drc) == "yes"} {
            enics_message "Checking DRC"
            check_drc -out_file $rpt_dir/drc.rpt
            delete_drc_markers
        }
        if {$options(-check_connectivity) == "yes"} {
            enics_message "Checking Connectivity"
            check_connectivity -out_file $rpt_dir/connectivity.rpt
            delete_drc_markers
        }
        if {$options(-check_design) == "yes"} {
            enics_message "Checking Design"
            check_legacy_design -all -out_dir $rpt_dir/check_design/
            enics_message "See HTML Report at $rpt_dir/check_design/$design(TOPLEVEL).main.htm"
            delete_drc_markers
        }
        if {$options(-save_db) == "yes"} {
            enics_message "Writing out Database"
            write_db $export_dir/dbs -verilog
        }
        if {$options(-pop_snapshot) == "yes"} {
            pop_snapshot_stack
            create_snapshot -name $this_run(stage)
            mkdir -p $rpt_dir/qor/
            report_qor -file $rpt_dir/qor/$design(TOPLEVEL).html -format html
        }
        ####################################
        ####   Init_Design Reports     ####
        ####################################
        if {$this_run(stage)=="init_design"} {
            enics_message "Starting specific reports for post import design"
            time_design -pre_place -report_dir $rpt_dir/time_design_setup
            report_timing -unconstrained -max_paths 20 > $rpt_dir/unconstrained_paths.rpt
        }

        ####################################
        ####      Floorplan Reports     ####
        ####################################
        if {$this_run(stage)=="floorplan"} {
            enics_message "Starting specific reports for floorplan stage"
            check_floorplan -report_density -out_file $rpt_dir/check_floorplan.rpt
            check_well_taps > $rpt_dir/well_taps.rpt
            check_drc -check_only special -out_file $rpt_dir/special_route_drc.rpt
            check_connectivity -type special -out_file $rpt_dir/special_route_connectivity.rpt
        }
        ####################################
        ####  Post Placement Reports    ####
        ####################################
        if {$this_run(stage)=="placement"} {
            enics_message "Starting specific reports for post placement stage"
            check_place $rpt_dir/check_place.rpt
            report_density_map
            report_place_density
            check_drc -ignore_trial_route -out_file $rpt_dir/drc.rpt
            time_design -pre_cts -ideal_clock -num_paths 20 -report_dir $rpt_dir/time_design_setup
        }
        ####################################
        ####     Post CTS Reports       ####
        ####################################
        if {$this_run(stage)=="cts"} {
            enics_message "Starting specific reports for post CTS stage"
            report_clock_tree_convergence -out_file $rpt_dir/clock_tree_convergence.rpt
            report_clock_trees -out_file $rpt_dir/clock_trees.rpt
            report_skew_groups -summary -out_file $rpt_dir/skew_groups.rpt
            time_design -post_cts -num_paths 20 -report_dir $rpt_dir/time_design_setup
        }
        if {$this_run(stage)=="post_cts_hold"} {
            enics_message "Starting specific reports after post CTS hold fixing"
            time_design -post_cts -num_paths 20 -report_dir $rpt_dir/time_design_hold
        }
        ####################################
        ####    Post Route Reports      ####
        ####################################
        if {$this_run(stage)=="route" || $this_run(stage)=="post_route_opt"} {
            enics_message "Starting specific reports after routing"
            set_db extract_rc_engine post_route
            set_db extract_rc_effort_level high
            set_db delaycal_enable_si true
            time_design -post_route -num_paths 20 -report_dir $rpt_dir/time_design_setup
            time_design -post_route -hold -num_paths 20 -report_dir $rpt_dir/time_design_hold
        }
        ####################################
        ####    Signoff Reports         ####
        ####################################
        if {$this_run(stage)=="signoff"} {
            enics_message "Starting specific reports for Sign Off"
            set_db extract_rc_engine post_route
            set_db extract_rc_effort_level signoff
            set_db delaycal_enable_si true
            time_design -sign_off -num_paths 50 -report_dir $rpt_dir/time_design_setup
            time_design -sign_off -hold -num_paths 50 -report_dir $rpt_dir/time_design_hold
        }
    }
} ; # END enics_create_stage_reports



proc get_num_of_cpus_enabled { fh } {
    if [catch {open $fh r} fileId] {
        puts stderr "Cannot open $fh: $fileId"
    } else {
        foreach line [split [read $fileId] \n] {
            if {[string match "*Total CPU*" $line]} {
                set cpusEnabled [string trim [lindex [split $line ":"] 1]]
            }
        }
        close $fileId
    }
    return $cpusEnabled
}

proc round_to_grid {grid point {round_dir "up"} {debug 0}} {
    # grid      : resolution to align to
    # point     : coordinate to align
    # round_dir : rounding direction
    if {$round_dir eq "up"} {
        set num_of_inst [expr int(ceil($point/$grid))]
        set result [expr $num_of_inst*$grid]
        set fix    [expr $result - $point]
        set shift [join [list "Shift: " "+" $fix] ""]
    } elseif {$round_dir eq "down"} {
        set num_of_inst [expr int(floor($point/$grid))]
        set result [expr $num_of_inst*$grid]
        set fix    [expr $point - $result]
        set shift [join [list "Shift: " "-" $fix] ""]
    } else {
        puts "Error! Use up or down round direction."
        return 0
    }

    if $debug {
        puts "Round-${round_dir} of $point value to $grid resolution --> $shift --> $result (with $num_of_inst instances)"
    }
    return $result
}

proc grow_box {ibox grow_hor_L grow_hor_R grow_ver_T grow_ver_B {debug 0}} {
    ####################################################################
    ## Expand any rectangular box = llx,lly,utx,ury in all directions ##
    ####################################################################

    set ibox_t [flat_hier_lst $ibox]
    set obox [list \
                  [expr [lindex $ibox_t 0] - [expr $grow_hor_L]] \
                  [expr [lindex $ibox_t 1] - [expr $grow_ver_B]] \
                  [expr [lindex $ibox_t 2] + [expr $grow_hor_R]] \
                  [expr [lindex $ibox_t 3] + [expr $grow_ver_T]]
             ]
    if {$debug} {
        puts "llx : [lindex $ibox_t 0] - [expr $grow_hor_L] --> [expr [lindex $obox 0]]"
        puts "lly : [lindex $ibox_t 1] - [expr $grow_ver_B] --> [expr [lindex $obox 1]]"
        puts "urx : [lindex $ibox_t 2] + [expr $grow_hor_R] --> [expr [lindex $obox 2]]"
        puts "ury : [lindex $ibox_t 3] + [expr $grow_ver_T] --> [expr [lindex $obox 3]]"
    }

    return $obox
}

proc flat_hier_lst {data} {
    ###############################################
    ## Flattens any hierarchical list to be flat ##
    ###############################################
    while { $data != [set data [join $data]] } { }
    return $data
}


proc lzip {l1 l2} {
    set res {}
    foreach x $l1 y $l2 {
        if { $x != "" } { lappend res $x }
        if { $y != "" } { lappend res $y }
    }
    return $res
}

proc listcomp {a b} {
    set diff {}
    foreach i $a {
        if {[lsearch -exact $b $i]!=-1} {
            lappend diff $i
        }
    }
    return $diff
}

proc listcomp_diff {a b} {
    set diff {}
    foreach i $a {
        if {[lsearch -exact $b $i]==-1} {
            lappend diff $i
        }
    }
    return $diff
}


proc density_screen {x1 y1 x2 y2 x y density} {
    set a1 $x1
    set b1 $y1
    set a2 [expr $a1 + $x]
    set b2 [expr $b1 + $y]

    create_place_blockage -type partial -density $density -area "$a1 $b1 $a2 $b2" -use_prefix

    set j $x1
    set i $y1

    while {$i <= $y2} {
        while {$j < $x2} {
            set a1 [expr $a1 + $x]
            set a2 [expr $a1 + $x]
            set j $a2
            if {$a2 <= $x2} {
                if {[expr $a2 + $x] > $x2} {
                    set box_go_east "$a1 $b1 $x2 $b2"
                } else { set box_go_east "$a1 $b1 $a2 $b2" }
                puts "${density}% density screen of box = $box_go_east"
                create_place_blockage -type partial -density $density -area $box_go_east -use_prefix
            }
        }

        set b1 [expr $b1 + $y]
        set b2 [expr $b1 + $y]
        set i $b2
        set j $x1
        set a1 $x1
        set a2 [expr $a1 + $x]
        if {$b2 <= $y2} {
            set box_go_north "$a1 $b1 $a2 $b2"
            puts "${density}% density screen of box = $box_go_north"
            create_place_blockage -type partial -density $density -area $box_go_north -use_prefix
        }
    }

    set j $x1
    set a1 [expr $x1 - $x]

    while {$j < $x2} {
        set a1 [expr $a1 + $x]
        set a2 [expr $a1 + $x]
        set j $a2
        if {[expr $j + $x] > $x2} {
            set box_go_east "$a1 $b1 $x2 $y2"
        } else {set box_go_east "$a1 $b1 $a2 $y2"}
        puts "${density}% density screen of box = $box_go_east"
        create_place_blockage -type partial -density $density -area $box_go_east -use_prefix
        set j [expr $j + $x]
    }
}

proc lcm_lst {lst {UPSCALE 1000}} {
    # UPSCALE used to prevent floating numbers for % TCL operator
    set lcm [lindex $lst 0]; # 1st item as starting value
    foreach i [lrange $lst 1 end] { # Skip 1st item
        set lcm [lcm $lcm $i $UPSCALE]
    }
    return $lcm
}

proc lcm {p q {UPSCALE 1000}} {
    # UPSCALE used to prevent floating numbers for % TCL operator
    set m [expr {$p * $q}]
    if {!$m} {return 0}
    return [expr ($UPSCALE * $m) / [gcd $p $q $UPSCALE]]
}

proc gcd {num1 num2 {UPSCALE 1000}} {
    # UPSCALE used to prevent floating numbers for % TCL operator
    set N1 [expr int([expr $UPSCALE * $num1])]
    set N2 [expr int([expr $UPSCALE * $num2])]
    while {[set tmp [expr {$N1%$N2}]]} {
        set N1 $N2
        set N2 [expr $tmp]
    }
    return $N2
}


proc point_rel_to_origin { inst_obj orient dx dy {debug 0}} {
    if {$debug} {
        puts "Processed instance object is $inst_obj"
        puts "Orientation = $orient"
    }
    switch $orient {
        r0 {
            set origin_x [get_db $inst_obj .bbox.ll.x]
            set origin_y [get_db $inst_obj .bbox.ll.y]
            set point    [list [expr $origin_x + $dx] [expr $origin_y + $dy]]
        }
        r90 {
            set origin_x [get_db $inst_obj .bbox.ur.x]
            set origin_y [get_db $inst_obj .bbox.ll.y]
            set point    [list [expr $origin_x - $dy] [expr $origin_y + $dx]]
        }
        r180 {
            set origin_x [get_db $inst_obj .bbox.ur.x]
            set origin_y [get_db $inst_obj .bbox.ur.y]
            set point    [list [expr $origin_x - $dx] [expr $origin_y - $dy]]
        }
        r270 {
            set origin_x [get_db $inst_obj .bbox.ll.x]
            set origin_y [get_db $inst_obj .bbox.ur.y]
            set point    [list [expr $origin_x + $dy] [expr $origin_y - $dx]]
        }
        mx {
            set origin_x [get_db $inst_obj .bbox.ll.x]
            set origin_y [get_db $inst_obj .bbox.ur.y]
            set point    [list [expr $origin_x + $dx] [expr $origin_y - $dy]]
        }
        mx90 {
            set origin_x [get_db $inst_obj .bbox.ll.x]
            set origin_y [get_db $inst_obj .bbox.ll.y]
            set point    [list [expr $origin_x + $dy] [expr $origin_y + $dx]]
        }
        my {
            set origin_x [get_db $inst_obj .bbox.ur.x]
            set origin_y [get_db $inst_obj .bbox.ll.y]
            set point    [list [expr $origin_x - $dx] [expr $origin_y + $dy]]
        }
        my90 {
            set origin_x [get_db $inst_obj .bbox.ur.x]
            set origin_y [get_db $inst_obj .bbox.ur.y]
            set point    [list [expr $origin_x - $dy] [expr $origin_y - $dx]]
        }
    }

    if {$debug} {
        puts "Origin (x,y) = ($origin_x,$origin_y)"
        puts "Shift: dx = $dx, dy = $dy"
        puts "Point  (x`,y`) = ([lindex $point 0], [lindex $point 1])"
    }

    return $point
}

proc ladd {l} {                 # Sum all list's items
    set total 0.0
    foreach nxt $l {
        set total [expr {$total + $nxt}]
    }
    return $total
}
