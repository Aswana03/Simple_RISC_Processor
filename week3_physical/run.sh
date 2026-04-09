#!/bin/bash

openroad <<EOF

read_lef NangateOpenCellLibrary.tech.lef
read_lef NangateOpenCellLibrary.macro.lef

read_liberty NangateOpenCellLibrary_typical.lib

read_verilog synth_final.v

link_design simple_risc_proc

read_sdc constraint.sdc

initialize_floorplan -die_area "0 0 100 100" -core_area "10 10 90 90"
place_pins -hor_layers metal2 -ver_layers metal3


global_placement
estimate_parasitics -placement

# 🔥 IMPORTANT FIX
set_wire_rc -signal -layer metal3
set_wire_rc -clock -layer metal5
make_tracks

global_route
detailed_route

report_checks

EOF
