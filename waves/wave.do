onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /CPU_testbench/CLOCK_PERIOD
add wave -noupdate /CPU_testbench/clk
add wave -noupdate /CPU_testbench/reset
add wave -noupdate /CPU_testbench/i
add wave -noupdate /CPU_testbench/dut/Reg2Loc
add wave -noupdate /CPU_testbench/dut/ALUSrc
add wave -noupdate /CPU_testbench/dut/Mem2Reg
add wave -noupdate /CPU_testbench/dut/RegWrite
add wave -noupdate /CPU_testbench/dut/MemWrite
add wave -noupdate /CPU_testbench/dut/BrTaken
add wave -noupdate /CPU_testbench/dut/ALUOp
add wave -noupdate /CPU_testbench/dut/BrLink
add wave -noupdate /CPU_testbench/dut/Inter
add wave -noupdate /CPU_testbench/dut/R30
add wave -noupdate /CPU_testbench/dut/LessThan
add wave -noupdate /CPU_testbench/dut/Reg2PC
add wave -noupdate -radix unsigned /CPU_testbench/dut/pcIn
add wave -noupdate -radix unsigned /CPU_testbench/dut/address
add wave -noupdate /CPU_testbench/dut/instruction
add wave -noupdate /CPU_testbench/dut/zero
add wave -noupdate /CPU_testbench/dut/negative
add wave -noupdate /CPU_testbench/dut/carry_out
add wave -noupdate /CPU_testbench/dut/overflow
add wave -noupdate -radix unsigned /CPU_testbench/dut/Rd
add wave -noupdate -radix unsigned /CPU_testbench/dut/Rn
add wave -noupdate -radix unsigned /CPU_testbench/dut/Rm
add wave -noupdate -radix binary /CPU_testbench/dut/opCode
add wave -noupdate -radix decimal /CPU_testbench/dut/Imm9
add wave -noupdate -radix unsigned /CPU_testbench/dut/Imm12
add wave -noupdate -radix decimal /CPU_testbench/dut/Imm19
add wave -noupdate -radix decimal /CPU_testbench/dut/Imm26
add wave -noupdate -radix unsigned /CPU_testbench/dut/registerFile/ReadRegister2
add wave -noupdate -radix decimal /CPU_testbench/dut/regOut1
add wave -noupdate -radix decimal /CPU_testbench/dut/regOut2
add wave -noupdate -radix decimal /CPU_testbench/dut/WriteData
add wave -noupdate -radix decimal /CPU_testbench/dut/ALUOut
add wave -noupdate -radix decimal /CPU_testbench/dut/MemOut
add wave -noupdate /CPU_testbench/dut/negativeFlag
add wave -noupdate /CPU_testbench/dut/overflowFlag
add wave -noupdate /CPU_testbench/dut/flagWrite
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {534953 ps} 0}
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
WaveRestoreZoom {0 ps} {2459298 ps}
