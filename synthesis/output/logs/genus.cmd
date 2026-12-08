# Cadence Genus(TM) Synthesis Solution, Version 25.12-s067_1, built Nov 17 2025 13:10:10

# Date: Sat Dec 05 21:59:58 2026
# Host: enicsw10.local (x86_64 w/Linux 5.14.0-611.16.1.el9_7.x86_64) (18cores*36cpus*2physical cpus*Intel(R) Xeon(R) Gold 6154 CPU @ 3.00GHz 25344KB)
# OS:   Rocky Linux 9.7 (Blue Onyx)

source synth.tcl
genus -no_gui -f synthesis/synth.tcl -log logs/genus.log
