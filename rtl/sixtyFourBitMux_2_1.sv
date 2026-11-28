module sixtyFourBitMux_2_1 (i0, i1, out, sel);
	input logic [63:0] i0, i1;
	input logic sel;
	output logic [63:0] out;
	
	genvar i;
	
		// called 64 times since this is a 5 bit mux
	generate 
		for(i=0; i < 64; i++) begin :s1
			mux2_1 s2 (.out(out[i]), .i0(i0[i]), .i1(i1[i]), .sel(sel));
			
		end
	endgenerate 
	
endmodule 
	