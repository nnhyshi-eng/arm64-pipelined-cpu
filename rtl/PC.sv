module PC (in, out, reset, clk);

	input logic reset, clk;
	input logic [63:0] in;
	output logic [63:0] out;
	
	genvar i;
	
	// saves the program counter value every clock cycle
	// saves a 64 bit value
	generate 
		for (i=0; i<64; i++) begin :s4
			D_FF ff(.q(out[i]), .d(in[i]), .reset(reset), .clk(clk));
			
		end
		
	endgenerate 
	
endmodule 
			
		