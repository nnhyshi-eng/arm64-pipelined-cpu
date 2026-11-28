`timescale 1ns/10ps
module oneALU (Ai, Bi, Cout, Cin, sel, outALU);
	input logic Ai, Bi, Cin;
	input logic [2:0] sel;
	output logic Cout, outALU;
	
	logic AND, OR, XOR, B0, Sum;
	
	// do simple operations on a gate level
	and #0.05 a1 (AND, Ai, Bi);
	xor #0.05 x1 (XOR, Ai, Bi);
	or #0.05 o1 (OR, Ai, Bi);
	
	// create adder to do subtraction and addition
	adder s1(.A(Ai),.B(Bi),.Cout(Cout), .Cin(Cin), .Sum(Sum), .sub(sel[0]));
	
	// input all operations into an 8:1 mux
	mux8_1 m1 (.out(outALU), .sel(sel), .in({1'bx, XOR, OR, AND, Sum, Sum, 1'bx, Bi}));
	
	
endmodule 
	