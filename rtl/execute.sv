module execute (clk, reset, regDa, regDb, WriteRegister, oldInter, oldMem2Reg, oldALUSrc, oldALUOp,
	oldBrLink, oldMemWrite, oldRegWrite,oldImm9, oldImm12, oldLinkPC, oldFlagWrite,
	exOut, memALUOut, memDb, memWriteReg, memMem2Reg, memMemWrite, memRegWrite,
	memBrLink, memLinkPC,negativeFlag, overflowFlag, zeroFlag, carryoutFlag);
	
	input logic clk, reset;
	
	// from regsiter
	input logic [63:0] regDa, regDb;
	input logic [4:0] WriteRegister;
	
	// constants
	input logic [8:0] oldImm9;
	input logic [11:0] oldImm12;
	
	// control logic
	input logic oldInter, oldMem2Reg, oldALUSrc;
	input logic [2:0] oldALUOp;
	input logic oldBrLink, oldMemWrite, oldRegWrite;
	input logic oldFlagWrite;
	
	// need to keep pc for bl
	input logic [63:0] oldLinkPC;
	
	// result for forwarding (picks between ALU out or pc + 4 for bl), 
	// not saved into register, since it is used during this cycle if needed
	output logic [63:0] exOut;
	
	// outputs to mem
	// memALUOut is the ALU output and is saved into register
	output logic [63:0] memALUOut, memDb;
	output logic [4:0] memWriteReg;
	
	// control signals to send to mem 
	output logic memMem2Reg, memMemWrite;
	output logic memRegWrite, memBrLink;
	
	// BL PC+4
	output logic [63:0] memLinkPC;
	
	// Flags for B.LT
	output logic negativeFlag, overflowFlag, zeroFlag, carryoutFlag;
	
	logic [63:0] ALUOut;
   logic [63:0] se9Out, se12Out;
   logic [63:0] ALUSrcIn1, ALUIn1;

   // alu flags
   logic negativeALU, overflowALU, zeroALU, carryALU;

   // Previously saved flags
   logic [3:0] savedFlags;

	// this stores into register at clock edge
	// ex: if we have a SUBS and have multiple instr after, still need to store SUBS
	// flags incase of a B. instruction
	registerVar #(.length(4)) flagRegister (.in({negativeALU, overflowALU, carryALU, zeroALU}),.en(oldFlagWrite),
    .out(savedFlags),.clk(clk),. reset(reset));
	
	
	// sign extend Imm 9 and zero extend Imm12 for operations LDUR, STUR, and ADDI
	signExtension #(.length(9)) s6 (.in(oldImm9), .out(se9Out));
	zeroExtension #(.length(12)) s7 (.in(oldImm12), .out(se12Out));
	sixtyFourBitMux_2_1 s8 (.i0(se12Out), .i1(se9Out), .out(ALUSrcIn1), .sel(oldInter));
	
	// make mux for input into ALU
	sixtyFourBitMux_2_1 s9 (.i0(regDb), .i1(ALUSrcIn1), .out(ALUIn1), .sel(oldALUSrc));

	alu aluunit(.A(regDa), .B(ALUIn1), .cntrl(oldALUOp), .result(ALUOut), .negative(negativeALU), .zero(zeroALU), .overflow(overflowALU), .carry_out(carryALU));
	
	sixtyFourBitMux_2_1 exForwardMux (.i0(ALUOut), .i1(oldLinkPC), .out(exOut), .sel(oldBrLink));
	
	// chooses between current ALU flags and previous ALU flags for B. instruction to be used in the current
	// reg/decode file. Not updated at the end of the clock edge
	mux2_1 negativeMux (.i0(savedFlags[3]),.i1(negativeALU),.out(negativeFlag), .sel(oldFlagWrite));
	mux2_1 overflowMux (.i0(savedFlags[2]),.i1(overflowALU),.out(overflowFlag),.sel(oldFlagWrite));
	mux2_1 carryMux (.i0(savedFlags[1]),.i1(carryALU),.out(carryoutFlag),.sel(oldFlagWrite));
	mux2_1 zeroMux (.i0(savedFlags[0]),.i1(zeroALU),.out(zeroFlag),.sel(oldFlagWrite));

	// save control signals for next cycle
	registerVar #(.length(1)) Mem2RegReg (.in(oldMem2Reg), .en(1'b1), .out(memMem2Reg), .clk(clk),. reset(reset));
	registerVar #(.length(1)) MemWriteReg (.in(oldMemWrite), .en(1'b1), .out(memMemWrite), .clk(clk),. reset(reset));
	registerVar #(.length(1)) RegWriteReg (.in(oldRegWrite), .en(1'b1), .out(memRegWrite), .clk(clk),. reset(reset));
	registerVar #(.length(1)) BrLinkReg (.in(oldBrLink), .en(1'b1), .out(memBrLink), .clk(clk),. reset(reset));

	register outputALU (.in(ALUOut), .en(1'b1), .out(memALUOut), .clk(clk),. reset(reset));
	register memregDb (.in(regDb), .en(1'b1), .out(memDb), .clk(clk),. reset(reset));
	registerVar #(.length(5)) memRegWriteReg (.in(WriteRegister), .en(1'b1), .out(memWriteReg), .clk(clk),. reset(reset));
	register BLTPC (.in(oldLinkPC), .en(1'b1), .out(memLinkPC), .clk(clk),. reset(reset));
	
endmodule 