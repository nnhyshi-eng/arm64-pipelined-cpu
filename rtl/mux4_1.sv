module mux4_1 (out, i0, i1, i2, i3, sel1, sel0);
	input logic i0, i1, i2, i3, sel1, sel0;
	output logic out;
	
	logic temp1, temp2;
	// use 3 2_1 muxes to make 4_1 mux
	mux2_1 stage1 (.out(temp1), .i0(i0), .i1(i1), .sel(sel0));
	mux2_1 stage (.out(temp2), .i0(i2), .i1(i3), .sel(sel0));
	mux2_1 stage2 (.out(out), .i0(temp1), .i1(temp2), .sel(sel1));
	
endmodule 