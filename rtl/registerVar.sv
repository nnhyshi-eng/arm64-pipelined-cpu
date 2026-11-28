module registerVar #(parameter length) (in, en, out, clk,reset);
	input logic [length - 1:0] in;
	input logic en, clk, reset;
	output logic [length - 1 :0] out;
	
	genvar i;
	
	generate 
		for(i=0; i< length; i++) begin :dff64 // create 64 dffEn for 64 bits per register
			D_FFen dffen(.q(out[i]), .d(in[i]), .reset(reset), .clk(clk), .en(en));
			
		end
	endgenerate 
endmodule 
	
	
			