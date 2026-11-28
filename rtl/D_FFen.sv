module D_FFen (q, d, reset, clk, en);
	output reg q;
	input d, reset, clk, en;
	
	logic out;
	
	// uses a 2:1 mux to create an enable DFF
	mux2_1 enable (.i0(q), .i1(d), .sel(en), .out(out));
	D_FF dff1 (.q(q), .d(out), .reset(reset), .clk(clk));
	
endmodule 