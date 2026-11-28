`timescale 1ns/10ps

module dec3_8 (sel, en, out);
	input logic [2:0] sel;
	input logic en;
	output logic [7:0] out;
	
	logic nsel2, a, b;
	
	// create logic on a gate level
	not #0.05 ns2 (nsel2, sel[2]);	
	and #0.05 g1 (a, en, sel[2]);
	and #0.05 g2 (b, en, nsel2);
	
	// uses 2:4 decoders
	dec2_4 d1 (.sel(sel[1:0]), .en(a), .out(out[7:4])); 
	dec2_4 d2 (.sel(sel[1:0]), .en(b), .out(out[3:0]));
	
endmodule 