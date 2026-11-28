# Create work library
vlib work

# Compile Verilog
#     All Verilog files that are part of this design should have
#     their own "vlog" line below.
vlog "./alustim.sv"
vlog "./adder.sv"
vlog "./oneALU.sv"
vlog "./mux2_1.sv"
vlog "./mux4_1.sv"
vlog "./alu.sv"
vlog "./mux8_1.sv"
vlog "./instructmem.sv"
vlog "./datamem.sv"
vlog "./regstim.sv"
vlog "./register.sv"
vlog "./regfile.sv"
vlog "./mux64_32.sv"
vlog "./mux32_1.sv"
vlog "./dec5_32.sv"
vlog "./dec3_8.sv"
vlog "./dec2_4.sv"
vlog "./D_FFen.sv"
vlog "./D_FF.sv"
vlog "./signExtension.sv"
vlog "./zeroExtension.sv"
vlog "./shiftTwo.sv"
vlog "./controlLogic.sv"
vlog "./fullAdder.sv"
vlog "./PC.sv"
vlog "./CPU.sv"
vlog "./fiveBitMux_2_1.sv"
vlog "./sixtyFourBitMux_2_1.sv"

vlog "./forwarding.sv"
vlog "./ifetch.sv"
vlog "./registerVar.sv"
vlog "./sixtyFourBitMux_4_1.sv"
vlog "./regDecode.sv"
vlog "./zeroflag.sv"
vlog "./execute.sv"
vlog "./mem.sv"



# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the
#     testbench module you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work CPU_testbench

# Source the wave do file
#     This should be the file that sets up the signal window for
#     the module you are testing.
do CPU_wave.do

# Set the window types
view wave
view structure
view signals

# Run the simulation
run -all

# End
