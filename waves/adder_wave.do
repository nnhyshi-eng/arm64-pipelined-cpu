onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /adder_testbench/A
add wave -noupdate /adder_testbench/B
add wave -noupdate /adder_testbench/Cin
add wave -noupdate /adder_testbench/sub
add wave -noupdate /adder_testbench/Sum
add wave -noupdate /adder_testbench/Cout
add wave -noupdate /adder_testbench/i
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {494 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 50
configure wave -gridperiod 100
configure wave -griddelta 2
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {1 ns}
