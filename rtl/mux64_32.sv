`timescale 1ns/10ps

module mux64_32 (read_data, reg_in, read_reg);
	output logic [63:0] read_data;
	input logic [31:0][63:0] reg_in;
	input logic [4:0] read_reg;
	
	logic [63:0][31:0] temp; // 64 muxes, 32 registers, 64 bits each
	
	genvar i, y;
	generate 
		for (i = 0; i < 64; i++) begin : eachbit
			for(y = 0; y< 32; y++) begin : eachreg
				assign temp[i][y] = reg_in[y][i]; // array row and column flipped on reg-in so
															 // each bit of each register gets one 32:1 mux
			end
			
			mux32_1 m32_1 (.in(temp[i]), .sel(read_reg), .out(read_data[i])); // creates 64 32:1 mux
																									// one mux for each bit, per register
		end
	endgenerate 
			
	
endmodule 