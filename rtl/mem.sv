module mem (clk, reset, memALUOut, memDb, memWriteReg, memMem2Reg, memMemWrite, memRegWrite, memBrLink, memLinkPC, wrWriteReg, wrRegWrite, memForwardData, RegWriteData);
	input clk, reset;
	input logic [63:0] memALUOut, memDb;
	input logic [4:0] memWriteReg;
	
	// control signals to send to mem 
	input logic memMem2Reg, memMemWrite;
	input logic memRegWrite, memBrLink;
	
	// BL PC+4
	input logic [63:0] memLinkPC;
	
	output logic [4:0] wrWriteReg;
	
	output logic wrRegWrite;
	
	// memForwardData is the value that is to be forwarded, updates right away
	// RegWriteData of the register that is to be written back to the register, updates at end of clock cycle
	output logic [63:0] memForwardData, RegWriteData;
	
	logic [63:0] BrLinkOut, memOut;
	
	
	datamem dataMemory (.address(memALUOut), .write_enable(memMemWrite), .read_enable(1'b1),
		.write_data(memDb), .clk(clk), .xfer_size(4'b1000), .read_data(memOut));

		
	// BrLink mux, choosing between ALU out and PC + 4
	sixtyFourBitMux_2_1 BrLinkMux (.i0(memALUOut), .i1(memLinkPC), .out(BrLinkOut), .sel(memBrLink));
	
	// Mem2Reg mux, choosing between memout and output of brlink
	sixtyFourBitMux_2_1 Mem2RegMux (.i0(BrLinkOut), .i1(memOut), .out(memForwardData), .sel(memMem2Reg));
	
	// save the value to be written to register, to a register for next cycle
	register regWriteData (.in(memForwardData), .en(1'b1), .out(RegWriteData), .clk(clk), .reset(reset));
	
	// save RegWrite and register to write to, used for next cycle
	registerVar #(.length(1)) regWrite (.in(memRegWrite), .en(1'b1), .out(wrRegWrite), .clk(clk),. reset(reset));
	registerVar #(.length(5)) writeReg (.in(memWriteReg), .en(1'b1), .out(wrWriteReg), .clk(clk),. reset(reset));

endmodule  
	
	
	

	
	
	
	
	
	
	
	
	
	
	