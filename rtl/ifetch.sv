module ifetch (clk, pcIn, instructionReg,PCReg, reset, currentPC);
	input logic clk, reset;
	input logic [63:0] pcIn;
	output logic [63:0] PCReg, currentPC;
	output logic [31:0] instructionReg;
	
	logic [31:0] instruction;


	PC counter(.in(pcIn), .out(currentPC), .reset(reset), .clk(clk));

	instructmem instmem(.address(currentPC), .instruction(instruction), .clk(clk));
	
	register pcregister(.in(currentPC), .en(1'b1), .out(PCReg), .clk(clk), .reset(reset));

	registerVar #(.length(32)) instructions (.in(instruction), .en(1'b1), .out(instructionReg), .clk(clk), .reset(reset));
	
endmodule 