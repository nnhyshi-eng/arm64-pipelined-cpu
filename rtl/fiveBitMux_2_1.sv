module fiveBitMux_2_1 (i0, i1, out, sel);
	input logic [4:0] i0, i1;
	input logic sel;
	output logic [4:0] out;
	
	genvar i;
	
	// called 5 times since this is a 5 bit mux
	generate 
		for(i=0; i < 5; i++) begin :s1
			mux2_1 s2 (.out(out[i]), .i0(i0[i]), .i1(i1[i]), .sel(sel));
			
		end
	endgenerate 
	
endmodule 
	
	