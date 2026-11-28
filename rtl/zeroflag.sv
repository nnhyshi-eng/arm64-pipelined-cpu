`timescale 1ns/10ps
module zeroflag (result, zero);
	input logic [63:0] result;
	output logic zero;
	
	logic [15:0] stage1;
	logic [3:0] stage2;
	logic out;
	
	genvar j;
	
	generate 
		for (j=0; j < 16; j++) begin: s7
			or #0.05 s6 (stage1[j], result[4*j], result[4*j+1], result[4*j+2], result [4*j+3]);
		end
		
		for (j=0; j < 4; j++) begin: s8
			or #0.05 s6 (stage2[j], stage1[4*j], stage1[4*j+1], stage1[4*j+2], stage1 [4*j+3]);
		end
	endgenerate
	
	or #0.05 s9 (out, stage2[0], stage2[1], stage2[2], stage2[3]);
	not #0.05 s10 (zero, out);
endmodule 