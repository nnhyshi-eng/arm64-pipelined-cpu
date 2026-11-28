`timescale 1ns/10ps

module mux2_1(out, i0, i1, sel);
	output logic out;
	input logic i0, i1, sel;
	
	// out = (i1 & sel) | (i0 & ~sel);
	
	logic nsel, a, b;
	
	// create logic on a gate level
	and #0.05 g1 (a, i1, sel);
	not #0.05 g2 (nsel, sel);
	and #0.05 g3 (b, i0, nsel);
	or  #0.05 g5 (out, a, b);
endmodule

module mux2_1_testbench();
	logic i0, i1, sel;
	logic out;

	mux2_1 dut (.out, .i0, .i1, .sel);
	
	initial begin
		sel=0; i0=0; i1=0; #10;
		sel=0; i0=0; i1=1; #10;
		sel=0; i0=1; i1=0; #10;
		sel=0; i0=1; i1=1; #10;
		sel=1; i0=0; i1=0; #10;
		sel=1; i0=0; i1=1; #10;
		sel=1; i0=1; i1=0; #10;
		sel=1; i0=1; i1=1; #10;
	end
endmodule
