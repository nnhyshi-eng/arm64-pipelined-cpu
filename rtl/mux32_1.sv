`timescale 1ns/10ps

module mux32_1 (in, sel, out);
	input logic [31:0] in;
	input logic [4:0] sel;
	output logic out;
	
	logic [15:0] out1; // 16 2:1 mux for first stage
	logic [7:0] out2;  // 8 2:1 mux for second stage
	logic [3:0] out3; // 4 2:1 mux for third stage
	logic [1:0] out4; // 2 2:! mux for fourth stage
	
	
	genvar i;
	
	generate
		// 2*i and 2*i + 1 since it needs two consecutive bits
	
		for (i=0; i< 16; i++) begin :stage1
			mux2_1 m1 (.out(out1[i]), .i0(in[2*i]), .i1(in[2*i+1]), .sel(sel[0]));
		end
		
		for (i=0; i < 8; i++) begin :stage2
			mux2_1 m2 (.out(out2[i]), .i0(out1[2*i]), .i1(out1[2*i+1]), .sel(sel[1]));
		end
		
		for(i=0; i<4; i++) begin :stage3
			mux2_1 m3 (.out(out3[i]), .i0(out2[2*i]), .i1(out2[2*i+1]), .sel(sel[2]));
		end
		
		for(i=0; i<2; i++) begin :stage4
			mux2_1 m4 (.out(out4[i]), .i0(out3[2*i]), .i1(out3[2*i+1]), .sel(sel[3]));
		end
		
	endgenerate
	
	mux2_1 m5 (.out(out), .i0(out4[0]), .i1(out4[1]), .sel(sel[4])); // use one mux for last stage
	
endmodule 


