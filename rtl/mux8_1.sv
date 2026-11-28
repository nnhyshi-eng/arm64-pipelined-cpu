module mux8_1 (out, sel, in);
	input logic [7:0] in;
	input logic [2:0] sel;
	output logic out;
	
	logic temp1, temp2;
	
	// use two 4_1 muxes and one 2_1 mux to create 8_1 mux
	mux4_1 s1 (.out(temp1), .i0(in[0]), .i1(in[1]), .i2(in[2]), .i3(in[3]), .sel1(sel[1]), .sel0(sel[0]));
	mux4_1 s2 (.out(temp2), .i0(in[4]), .i1(in[5]), .i2(in[6]), .i3(in[7]), .sel1(sel[1]), .sel0(sel[0]));
	mux2_1 s3 (.out(out), .i0(temp1), .i1(temp2), .sel(sel[2]));
	
endmodule 