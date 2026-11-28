// Test bench for ALU
`timescale 1ns/10ps

// Meaning of signals in and out of the ALU:

// Flags:
// negative: whether the result output is negative if interpreted as 2's comp.
// zero: whether the result output was a 64-bit zero.
// overflow: on an add or subtract, whether the computation overflowed if the inputs are interpreted as 2's comp.
// carry_out: on an add or subtract, whether the computation produced a carry-out.

// cntrl			Operation						Notes:
// 000:			result = B						value of overflow and carry_out unimportant
// 010:			result = A + B
// 011:			result = A - B
// 100:			result = bitwise A & B		value of overflow and carry_out unimportant
// 101:			result = bitwise A | B		value of overflow and carry_out unimportant
// 110:			result = bitwise A XOR B	value of overflow and carry_out unimportant

module alustim();

	parameter delay = 100000;

	logic		[63:0]	A, B;
	logic		[2:0]		cntrl;
	logic		[63:0]	result;
	logic					negative, zero, overflow, carry_out ;

	parameter ALU_PASS_B=3'b000, ALU_ADD=3'b010, ALU_SUBTRACT=3'b011, ALU_AND=3'b100, ALU_OR=3'b101, ALU_XOR=3'b110;
	

	alu dut (.A, .B, .cntrl, .result, .negative, .zero, .overflow, .carry_out);

	// Force %t's to print in a nice format.
	initial $timeformat(-9, 2, " ns", 10);

	integer i;
	logic [63:0] test_val;
	initial begin
	
		$display("%t testing PASS_A operations", $time);
		cntrl = ALU_PASS_B;
		for (i=0; i<100; i++) begin
			A = $random(); B = $random();
			#(delay);
			assert(result == B && negative == B[63] && zero == (B == '0));
		end
		
		// test regular addition (carry out = 0, overflow = 0, negative = 0, zero = 0)
		$display("%t testing addition", $time);
		cntrl = ALU_ADD;
		A = 64'h0000000000000001; B = 64'h0000000000000001;
		#(delay);
		assert(result == 64'h0000000000000002 && carry_out == 0 && overflow == 0 && negative == 0 && zero == 0);
		
		// test addition with carry out and zero flag true  -1 + 1 = 0
		A = -64'sd1; B = 64'd1;
		#(delay);
		assert(result == 64'd0 && carry_out == 1 && zero == 1);
		
		// test addition with overflow and negative flag true 
		A = 64'h7FFFFFFFFFFFFFFF; B = 64'd1; //max pos num + 1 
		#(delay);
		assert(result == 64'h8000000000000000 && overflow == 1 && negative == 1);
		
		
		cntrl = ALU_SUBTRACT;
		// test subtraction resulting in zero (zero flag, carry out flag) 
		A = 64'd10; B = 64'd10;
		#(delay);
		assert(result == 64'd0 && zero == 1 && negative == 0);
		
		// test subtraction resulting in negative num 10-15=-5 (negative flag)
		A = 64'd10; B = 64'd15;
		#(delay);
		assert(result == -64'sd5 && negative == 1);
		
		// test overflow using subtraction carry out is also true
		A = 64'h8000000000000000; B = 64'd1; // Min negative number - 1
		#(delay);
		assert(result == 64'h7FFFFFFFFFFFFFFF && overflow == 1 && negative == 0);
		
		// test AND
		cntrl = ALU_AND;
		for (i=0; i<100; i++) begin
			A = {$random(), $random()};
			B = {$random(), $random()};
			#(delay);
			assert(result == (A & B) && negative == result[63] && zero == (result == '0));
		end
		
		// test OR
		cntrl = ALU_OR;
		for (i=0; i<100; i++) begin
			A = {$random(), $random()}; 
			B = {$random(), $random()};
			#(delay);
			assert(result == (A | B) && negative == result[63] && zero == (result == '0));
		end
		
		// test XOR
		cntrl = ALU_XOR;
		for (i=0; i<100; i++) begin
			A = {$random(), $random()}; 
			B = {$random(), $random()};
			#(delay);
			assert(result == (A ^ B) && negative == result[63] && zero == (result == '0));
		end

		$stop;
		
	end
endmodule
