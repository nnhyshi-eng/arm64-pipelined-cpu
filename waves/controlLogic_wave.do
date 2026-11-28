onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /controlLogic_testbench/opCode
add wave -noupdate /controlLogic_testbench/zero
add wave -noupdate /controlLogic_testbench/negative
add wave -noupdate /controlLogic_testbench/overflow
add wave -noupdate /controlLogic_testbench/Reg2Loc
add wave -noupdate /controlLogic_testbench/ALUSrc
add wave -noupdate /controlLogic_testbench/Mem2Reg
add wave -noupdate /controlLogic_testbench/RegWrite
add wave -noupdate /controlLogic_testbench/MemWrite
add wave -noupdate /controlLogic_testbench/BrTaken
add wave -noupdate /controlLogic_testbench/BrLink
add wave -noupdate /controlLogic_testbench/Inter
add wave -noupdate /controlLogic_testbench/R30
add wave -noupdate /controlLogic_testbench/LessThan
add wave -noupdate /controlLogic_testbench/Reg2PC
add wave -noupdate /controlLogic_testbench/ALUOp
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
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
