`timescale 1ns/10ps

module dec2_4 (sel, en, out);
	input logic [1:0] sel;
	input logic en;
	output logic [3:0] out;
	
	logic nsel0, nsel1;
	
	// create logic on a gate level
	not #0.05 ns0 (nsel0, sel[0]);
	not #0.05 ns1 (nsel1, sel[1]);
	
   and #0.05 a0 (out[0], en, nsel1, nsel0);// 00
   and #0.05 a1 (out[1], en, nsel1, sel[0]);// 01
   and #0.05 a2 (out[2], en, sel[1], nsel0);// 10
   and #0.05 a3 (out[3], en, sel[1], sel[0]);// 11
endmodule 

module dec2_4_testbench();
	logic [1:0] sel;
	logic en;
	logic [3:0] out;
	
	dec2_4 dut (.sel(sel), .en(en), .out(out));
	
	initial begin
		sel = 2'b00; en = 1'b1; #10; // out is 0001
		sel = 2'b01; en = 1'b1; #10; // out is 0010
		sel = 2'b10; en = 1'b1; #10; // out is 0100
		sel = 2'b11; en = 1'b1; #10; // out is 1000
		sel = 2'b00; en = 1'b0; #10; // out is 0000
		sel = 2'b01; en = 1'b0; #10; // out is 0000
		sel = 2'b10; en = 1'b0; #10; // out is 0000
		sel = 2'b11; en = 1'b0; #10; // out is 0000
	end 
endmodule 
