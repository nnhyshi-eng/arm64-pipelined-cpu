`timescale 1ns/10ps
module CPU (clk, reset);
	input logic clk, reset;

	logic [63:0] PCReg, pcIn, currentPC;
	logic [31:0] instructionReg;
	
	// control logic wires
	logic zero, negativeFlag, overflowFlag, Reg2Loc, ALUSrc, Mem2Reg, RegWrite, MemWrite, BrTaken, 
		BrLink, Inter, R30, LessThan, Reg2PC, flagWrite, zeroFlag, carryoutFlag;
	logic [2:0] ALUOp;
	logic [10:0] opCode;
	
	// decode stage logic wires
	logic [63:0] wbWriteData, regDa, regDb;
	logic wbRegWrite;
	logic [4:0] wbWriteReg, oldRn, oldRm;
	
	logic [4:0] aluRegPrev, memRegPrev, WriteRegister;
	logic prevWrite, prev2Write;
	logic [63:0] exOut, memOut, PCExec;
	
	logic [8:0] oldImm9;
	logic [11:0] oldImm12;
	
	logic oldInter, oldMem2Reg, oldALUSrc, oldBrLink, oldMemwrite, oldRegWrite, oldFlagWrite, zeroCBZ;
	logic [2:0] oldALUOp;
	
	
	// execute stage logic wires
	logic [63:0] memALUOut, memDb;
	logic [4:0] memWriteReg;
	logic memMem2Reg, memMemWrite, memRegWrite, memBrLink;
	logic [63:0] memLinkPC;
	
	
	// memory stage logic wires
	logic [4:0] wrWriteReg;
	logic wrRegWrite;
	logic [63:0] memForwardData, RegWriteData;
	
	assign aluRegPrev = WriteRegister;
	assign memRegPrev = memWriteReg;
	
	assign prevWrite = oldRegWrite;
	assign prev2Write = memRegWrite;
	
	
	// instruction fetch stage
	ifetch instFetchStage (.clk(clk), .pcIn(pcIn), .instructionReg(instructionReg), .PCReg(PCReg), .reset(reset), .currentPC(currentPC));
	
	
	// call control logic
	controlLogic ControlLogic (.opCode(instructionReg[31:21]), .zero(zeroCBZ), .negativeFlag(negativeFlag), .overflowFlag(overflowFlag), .Reg2Loc(Reg2Loc),
		.ALUSrc(ALUSrc), .Mem2Reg(Mem2Reg), .RegWrite(RegWrite), .MemWrite(MemWrite), .BrTaken(BrTaken), .ALUOp(ALUOp), .BrLink(BrLink),
		.Inter(Inter), .R30(R30), .LessThan(LessThan), .Reg2PC(Reg2PC), .flagWrite(flagWrite));

	// call regDecode stage
	regDecode RegDecodeStage (.clk(clk), .reset(reset), .PCReg(PCReg), .currentPC(currentPC), .pcIn(pcIn), .instruction(instructionReg), .BrTaken(BrTaken), .LessThan(LessThan), .Reg2PC(Reg2PC),
		.Reg2Loc(Reg2Loc), .Inter(Inter), .R30(R30), .RegWrite(RegWrite), .wbWriteData(wbWriteData), .wbWriteReg(wbWriteReg), .wbRegWrite(wbRegWrite), .aluRegPrev(aluRegPrev), .memRegPrev(memRegPrev),
		.prevWrite(prevWrite), .prev2Write(prev2Write), .regDa(regDa), .regDb(regDb), .Mem2Reg(Mem2Reg), .ALUSrc(ALUSrc), .ALUOp(ALUOp), .MemWrite(MemWrite), .BrLink(BrLink), .WriteRegister(WriteRegister),
		.oldRn(oldRn), .oldRm(oldRm), .oldInter(oldInter), .oldMem2Reg(oldMem2Reg), .oldALUSrc(oldALUSrc), .oldALUOp(oldALUOp), .oldBrLink(oldBrLink), .oldMemwrite(oldMemwrite), .oldRegWrite(oldRegWrite), 
		.oldFlagWrite(oldFlagWrite), .exOut(exOut), .memOut(memOut), .zeroCBZ(zeroCBZ), .PCExec(PCExec), .flagWrite(flagWrite), .oldImm9(oldImm9), .oldImm12(oldImm12));	

	// execute stage
	execute executeStage (.clk(clk),. reset(reset), .regDa(regDa), .regDb(regDb), .WriteRegister(WriteRegister), .oldInter(oldInter), .oldMem2Reg(oldMem2Reg), .oldALUSrc(oldALUSrc), .oldALUOp(oldALUOp),
		.oldBrLink(oldBrLink), .oldMemWrite(oldMemwrite), .oldRegWrite(oldRegWrite), .oldImm9(oldImm9), .oldImm12(oldImm12), .oldLinkPC(PCExec), .oldFlagWrite(oldFlagWrite),
		.exOut(exOut), .memALUOut(memALUOut), .memDb(memDb), .memWriteReg(memWriteReg), .memMem2Reg(memMem2Reg), .memMemWrite(memMemWrite), .memRegWrite(memRegWrite),
		.memBrLink(memBrLink), .memLinkPC(memLinkPC), .negativeFlag(negativeFlag), .overflowFlag(overflowFlag), .zeroFlag(zeroFlag), .carryoutFlag(carryoutFlag));
	
	// memory stage
	mem memoryStage (.clk(clk),. reset(reset), .memALUOut(memALUOut), .memDb(memDb), .memWriteReg(memWriteReg), .memMem2Reg(memMem2Reg), .memMemWrite(memMemWrite), .memRegWrite(memRegWrite), .memBrLink(memBrLink), .memLinkPC(memLinkPC),
		.wrWriteReg(wbWriteReg), .wrRegWrite(wbRegWrite), .memForwardData(memOut), .RegWriteData(wbWriteData));

	
endmodule


`timescale 1ns/10ps

module CPU_testbench();
	logic clk, reset;
	
	CPU dut (.clk(clk), .reset(reset));
	
	// Set up a simulated clock.	
	parameter CLOCK_PERIOD=100;	
	initial begin	
		clk <= 0;	
		forever #(CLOCK_PERIOD/2) clk <= ~clk;	// Forever toggle the clock
	end	
	logic [63:0] mem0, mem8, mem16;

	assign mem0 = {dut.memoryStage.dataMemory.mem[7], dut.memoryStage.dataMemory.mem[6], dut.memoryStage.dataMemory.mem[5], dut.memoryStage.dataMemory.mem[4],
		dut.memoryStage.dataMemory.mem[3], dut.memoryStage.dataMemory.mem[2], dut.memoryStage.dataMemory.mem[1], dut.memoryStage.dataMemory.mem[0]};

	assign mem8 = {dut.memoryStage.dataMemory.mem[15], dut.memoryStage.dataMemory.mem[14],dut.memoryStage.dataMemory.mem[13], dut.memoryStage.dataMemory.mem[12],
		dut.memoryStage.dataMemory.mem[11], dut.memoryStage.dataMemory.mem[10], dut.memoryStage.dataMemory.mem[9],  dut.memoryStage.dataMemory.mem[8]};

	assign mem16 = {dut.memoryStage.dataMemory.mem[23], dut.memoryStage.dataMemory.mem[22],dut.memoryStage.dataMemory.mem[21], dut.memoryStage.dataMemory.mem[20],
		dut.memoryStage.dataMemory.mem[19], dut.memoryStage.dataMemory.mem[18], dut.memoryStage.dataMemory.mem[17], dut.memoryStage.dataMemory.mem[16]};
	
	integer i, r;
	initial begin
		reset <= 1; @(posedge clk);
		reset <= 0; @(posedge clk);
		for (i = 0; i < 1000; i++) begin 
			@(posedge clk);
		end
		
		// Print final register values
		for (r = 0; r < 32; r++) begin
			$display("X%0d = %0d (0x%h)", r, $signed(dut.RegDecodeStage.decodeInstr.reg_out[r]), dut.RegDecodeStage.decodeInstr.reg_out[r]);
		end
		
		$display("Mem[0]  = %0d", mem0);
		$display("Mem[8]  = %0d", mem8);
		$display("Mem[16] = %0d", mem16);
		$stop;
	end
endmodule

	