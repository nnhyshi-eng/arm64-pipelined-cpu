module sixtyFourBitMux_4_1 (i0, i1, i2, i3, out, sel);
	input logic [63:0] i0, i1, i2, i3;
	input logic [1:0] sel;
	output logic [63:0] out;
	
	genvar i;
	
		// called 64 times
	generate 
		for(i=0; i < 64; i++) begin :s1
			mux4_1 s2 (.out(out[i]), .i0(i0[i]), .i1(i1[i]), .i2(i2[i]), .i3(i3[i]), .sel1(sel[1]), .sel0(sel[0]));
			
		end
	endgenerate 
	
endmodule 