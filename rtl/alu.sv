`timescale 1ns/10ps
module alu(A, B, cntrl, result, negative, zero, overflow, carry_out);

	input logic [63:0] A, B;
	input logic [2:0] cntrl;
	output logic [63:0] result;
	output logic negative, zero, overflow, carry_out;
	
	logic [63:0] Cout;
	logic [15:0] stage1;
	logic [3:0] stage2;
	logic realResult;
	
	// create the least significant bit ALU, with a Cin = cntrl[0]
	oneALU s1(.Ai(A[0]), .Bi(B[0]), .Cout(Cout[0]), .Cin(cntrl[0]), .sel(cntrl), .outALU(result[0]));
	
	genvar i;
	
	generate 
		// create the rest of the 63 ALUs to complete one register
		for (i=1; i< 64; i++) begin :s2
			oneALU s11(.Ai(A[i]), .Bi(B[i]), .Cout(Cout[i]), .Cin(Cout[i-1]), .sel(cntrl), .outALU(result[i]));
			
		end
	endgenerate 
	
	// create negative flag, which is the most significant bit of the result
	assign negative = result[63];
	
	
	// create loops to get zero flag
	// 16 OR gates, then 4 OR gates, then one OR gate
	// NOT result of output
	// need to OR all ALU outputs (result), but only max of 4 inputs per gate
	genvar j;
	
	generate 
		for (j=0; j < 16; j++) begin: s7
			or #0.05 s6 (stage1[j], result[4*j], result[4*j+1], result[4*j+2], result [4*j+3]);
		end
		
		for (j=0; j < 4; j++) begin: s8
			or #0.05 s6 (stage2[j], stage1[4*j], stage1[4*j+1], stage1[4*j+2], stage1 [4*j+3]);
		end
	endgenerate
	
	or #0.05 s9 (realResult, stage2[0], stage2[1], stage2[2], stage2[3]);
	not #0.05 s10 (zero, realResult);
	
	// overflow flag
	xor #0.05 s4 (overflow, Cout[63], Cout[62]);
	
	// carryout flag, which is the last carryout
	assign carry_out = Cout[63];
endmodule
