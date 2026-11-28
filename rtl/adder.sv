`timescale 1ns/10ps
module adder (A,B,Cout, Cin, Sum, sub);
	input logic A, B, Cin, sub;
	output logic Sum, Cout;
	
	logic B0, nB; 
	logic tmp1, tmp2, tmp3; 
	logic m1, m2, m3, m4;
	
	// not b input for subtract operation
	not #0.05 b (nB, B);
	
	// input into mux to decide if subtract or not
	mux2_1 mux1(.out(B0), .i0(B), .i1(nB), .sel(sub));
	
	// find Cout
	and #0.05 out1 (tmp1, A, B0); 
	and #0.05 out2 (tmp2, A, Cin); 
	and #0.05 out3 (tmp3, B0, Cin); 
	or  #0.05 out4 (Cout, tmp1, tmp2, tmp3);
	
	// find the sum of inputs
	xor #0.05 sum1 (Sum, A, B0, Cin);


endmodule 


module adder_testbench();
	logic A, B, Cin, sub;
	logic Sum, Cout;

	adder s1 (.*);
	
	integer i;
	// test all combninations of 4 inputs
	initial begin
		for (i = 0; i < 16; i++) begin
			{sub, Cin, A, B} = i[3:0]; #10; 
		end
		
		$stop;
	end

endmodule
	
	