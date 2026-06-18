vlog list.svh +define+DEBUG
vopt top +cover=fcbest -o 5WT_5RD
vsim -novopt -suppress 12110 top +test_name=5WT_5RD +N=16
coverage save -onexit 5WT_5RD.ucdb
add wave -r sim:/top/*
run -all
