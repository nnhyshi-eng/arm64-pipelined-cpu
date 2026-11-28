`timescale 1ns/10ps

module regDecode (clk, reset, PCReg, currentPC, pcIn, instruction, BrTaken, LessThan, Reg2PC,
	Reg2Loc, Inter, R30, RegWrite, wbWriteData, wbWriteReg, wbRegWrite, aluRegPrev, memRegPrev,
	prevWrite, prev2Write, regDa, regDb, Mem2Reg, ALUSrc, ALUOp, MemWrite, BrLink, WriteRegister,
	oldRn, oldRm, oldInter, oldMem2Reg, oldALUSrc, oldALUOp, oldBrLink, oldMemwrite, oldRegWrite, oldFlagWrite, exOut, memOut, zeroCBZ, PCExec,flagWrite, oldImm9, oldImm12);	 
	
	
	input logic clk, reset; 
	logic nClk;
	not #0.05 notClk (nClk, clk);
	
	// from ifetch stage
	input logic [31:0] instruction;
	input logic [63:0] PCReg, currentPC;
	
	// from control logic 
	input logic Reg2Loc, ALUSrc, Mem2Reg, RegWrite, MemWrite, BrTaken, 
		BrLink, Inter, R30, LessThan, Reg2PC, flagWrite;
	input logic [2:0] ALUOp;
	 
	// from previous instructions
	input logic [63:0] exOut, memOut;
	
	// from write stage
	input logic [63:0] wbWriteData;
	input logic [4:0] wbWriteReg;
	input logic wbRegWrite;
	
	// from ex and mem
	input logic [4:0] aluRegPrev, memRegPrev;
	input logic prevWrite, prev2Write;
	
	// write register for the curr inst, Rd value, as well as Rn and Rm
	output logic [4:0] WriteRegister, oldRn, oldRm;
	
	output logic oldInter, oldMem2Reg, oldALUSrc, oldBrLink, oldMemwrite, oldRegWrite, oldFlagWrite;
	output logic [2:0] oldALUOp;
	
	// new pc 
	output logic [63:0] pcIn, PCExec;
	
	// saved register outputs
	output logic [63:0] regDa, regDb;
	
	// cbz logic
	output logic zeroCBZ;
	
	output logic [8:0] oldImm9;
	output logic [11:0] oldImm12;
	
	
	logic [18:0] Imm19;
	logic [25:0] Imm26;
	logic [8:0] Imm9;
	logic [11:0] Imm12;
	
	logic [63:0] pcAndFourOut, pcAndInterOut;
	logic [63:0] se26Out, se19Out;
	logic [63:0] shiftInWire, shiftOutWire;
	logic [63:0] BrTakenOut;
	
	logic [4:0] ReadRegister2;
	logic [63:0] regouta, regoutb, forwardedDa, forwardedDb;
	
	logic [1:0] forwardDa, forwardDb;
	logic [63:0] forwardOutA, forwardOutB;
	
	logic [4:0] Rd, Rn, Rm;
   logic [10:0] opCode;
	
	logic [4:0] Aw;
	logic [63:0] linkPC;

	
	assign Rd = instruction[4:0];
	assign Rn = instruction[9:5];
	assign Rm = instruction[20:16];
	
	assign opCode = instruction[31:21];
	
	assign Imm9  = instruction[20:12];
	assign Imm12 = instruction[21:10];
	assign Imm19 = instruction[23:5];
	assign Imm26 = instruction[25:0];
		
	// select address of reg file
	fiveBitMux_2_1 s4 (.i0(Rm), .i1(Rd), .out(ReadRegister2), .sel(Reg2Loc));
	
	// select register to write to 
	fiveBitMux_2_1 s5 (.i0(Rd), .i1(5'b11110), .out(Aw), .sel(R30));


	regfile decodeInstr (.ReadData1(regouta), .ReadData2(regoutb), .WriteData(wbWriteData), .ReadRegister1(Rn), .ReadRegister2(ReadRegister2), .WriteRegister(wbWriteReg),
					 .RegWrite(wbRegWrite), .clk(nClk));
	
	// create pc + 4 by calling full adder
	fullAdder pcPlusFour (.A(currentPC), .B(64'd4), .out(pcAndFourOut));
	
	// create pc + intermediate value
	// sign extend Imm26 and Imm19 
	signExtension #(.length(26)) signExtend26 (.in(Imm26), .out(se26Out));
	signExtension #(.length(19)) signExtend19 (.in(Imm19), .out(se19Out));
	
	sixtyFourBitMux_2_1 muxLessThan (.i0(se26Out), .i1(se19Out), .out(shiftInWire), .sel(LessThan));
	shiftTwo shifter (.in(shiftInWire), .out(shiftOutWire));
	fullAdder pcPlusInter (.A(shiftOutWire), .B(PCReg), .out(pcAndInterOut));
	
	// mux to decide what branch to take, inputs are pc + 4 or pc + intermediate
	sixtyFourBitMux_2_1 muxBrTaken (.i0(pcAndFourOut), .i1(pcAndInterOut), .out(BrTakenOut), .sel(BrTaken));
	
	sixtyFourBitMux_2_1 muxReg2PC (.i0(BrTakenOut), .i1(forwardedDb), .out(pcIn), .sel(Reg2PC));
	
	forwarding forwardUnit (.Rn(Rn), .Rm(Rm), .Rd(Rd), .opCode(opCode), .aluRegPrev(aluRegPrev), .memRegPrev(memRegPrev), .prevWrite(prevWrite), .prev2Write(prev2Write), .forwardDa(forwardDa), .forwardDb(forwardDb));
	
	sixtyFourBitMux_4_1 daForward (.i0(regouta), .i1(exOut), .i2(memOut), .i3(64'd0), .out(forwardedDa), .sel(forwardDa));
	sixtyFourBitMux_4_1 dbForward (.i0(regoutb), .i1(exOut), .i2(memOut), .i3(64'd0), .out(forwardedDb), .sel(forwardDb));
	
	zeroflag cbz(.result(forwardedDb), .zero(zeroCBZ));
	fullAdder pcLinkAdder (.A(PCReg), .B(64'd4), .out(linkPC));
	
	register Da (.in(forwardedDa), .en(1'b1), .out(regDa), .clk(clk),. reset(reset));
	register Db (.in(forwardedDb), .en(1'b1), .out(regDb), .clk(clk),. reset(reset));
	register savePC (.in(linkPC), .en(1'b1), .out(PCExec), .clk(clk),. reset(reset));
	registerVar #(.length(5)) regRd (.in(Aw), .en(1'b1), .out(WriteRegister), .clk(clk),. reset(reset));
	registerVar #(.length(5)) regRn (.in(Rn), .en(1'b1), .out(oldRn), .clk(clk),. reset(reset));
	registerVar #(.length(5)) regRm (.in(Rm), .en(1'b1), .out(oldRm), .clk(clk),. reset(reset)); 
	
	registerVar #(.length(9)) regimm9 (.in(Imm9), .en(1'b1), .out(oldImm9), .clk(clk),. reset(reset));
	registerVar #(.length(12)) regimm12 (.in(Imm12), .en(1'b1), .out(oldImm12), .clk(clk),. reset(reset)); 
			
	registerVar #(.length(1)) regInter (.in(Inter), .en(1'b1), .out(oldInter), .clk(clk),. reset(reset));
	registerVar #(.length(1)) regWrite (.in(RegWrite), .en(1'b1), .out(oldRegWrite), .clk(clk),. reset(reset));
	registerVar #(.length(1)) regMem2Reg (.in(Mem2Reg), .en(1'b1), .out(oldMem2Reg), .clk(clk),. reset(reset));
	registerVar #(.length(1)) regALUSrc (.in(ALUSrc), .en(1'b1), .out(oldALUSrc), .clk(clk),. reset(reset));
	registerVar #(.length(3)) regALUOp (.in(ALUOp), .en(1'b1), .out(oldALUOp), .clk(clk),. reset(reset));
	registerVar #(.length(1)) redBrLink (.in(BrLink), .en(1'b1), .out(oldBrLink), .clk(clk),. reset(reset));
	registerVar #(.length(1)) regMemwrite (.in(MemWrite), .en(1'b1), .out(oldMemwrite), .clk(clk),. reset(reset));
	registerVar #(.length(1)) regFlagWrite (.in(flagWrite), .en(1'b1), .out(oldFlagWrite), .clk(clk),. reset(reset));
endmodule 