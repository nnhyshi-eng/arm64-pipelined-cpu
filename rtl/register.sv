module register (in, en, out, clk,reset);
	input logic [63:0] in;
	input logic en, clk,reset;
	output logic [63:0] out;
	
	genvar i;
	
	generate 
		for(i=0; i< 64; i++) begin :dff64 // create 64 dffEn for 64 bits per register
			D_FFen dffen(.q(out[i]), .d(in[i]), .reset(reset), .clk(clk), .en(en));
			
		end
	endgenerate 
endmodule 
	
	
			