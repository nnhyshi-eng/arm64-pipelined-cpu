module shiftTwo (in, out);
	input logic [63:0] in;
	output logic [63:0] out;
	
	// shifts to the left by 2, by taking the bottom 62 bits and shifting that up
	// then adding two bits of zero to the end
	assign out = {in[61:0], 2'b00};

endmodule
	
	
module shiftTwo_testbench();
	logic [63:0] in;
	logic [63:0] out;
	
	shiftTwo dut (in, out);
	
	initial begin
		in = 64'd1; #10;
		in = 64'd5; #10;
		in = 64'd10; #10;
		in = 64'd100; #10;
		in = 64'd0; #10;
		$stop;
	end
endmodule