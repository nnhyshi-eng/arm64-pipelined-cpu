module zeroExtension #(parameter length) (in, out);
	input logic [length-1:0] in;
	output logic [63:0] out;
	
	// does zero extension
	assign out = $unsigned(in);
endmodule
	
	
	
module zeroExtension_testbench();
	logic [15:0] in;
	logic [63:0] out;
	logic [9:0] inOne;
	logic [63:0] outOne;
	
	// test two different zeroExtension of different lengths
	zeroExtension #(.length(16)) dut1 (in, out);
	zeroExtension #(.length(10)) dut2 (inOne, outOne);
	
	initial begin
		in = 16'h0005; #10;
		in = 16'hFFFF; #10;
		in = 16'h8000; #10;
		in = 16'h7FFF; #10;
		
		inOne = 10'h005; #10;
		inOne = 10'h3FF; #10;
		inOne = 10'h200; #10;
		inOne = 10'h1FF; #10;
		
		$stop;
	end
endmodule