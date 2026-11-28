module dec5_32 (sel, en, out);
	input logic [4:0] sel;
	input logic en;
	output logic [31:0] out;
	
	logic [3:0] out2_4;
	
	dec2_4 stage1 (.sel(sel[4:3]), .en(en), .out(out2_4)); // 1 2:4 decoder for first stage
	
	genvar i;
	generate 
		 for( i=0; i<4; i++) begin : secondlevel // 4 3:8 decoders for second stage
			dec3_8 stage2 (.sel(sel[2:0]), .en(out2_4[i]), .out(out[((i*8)+7):i*8]));
		end
		
	endgenerate 
	
endmodule 