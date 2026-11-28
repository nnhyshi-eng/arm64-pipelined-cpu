module fullAdder (A, B, out);
	input logic [63:0] A, B;
	output logic [63:0] out;
	logic [63:0] cout;
	
	// Cin for an full adder is always zero for the least significant bit
	adder s3 (.A(A[0]), .B(B[0]), .Cout(cout[0]), .Cin(1'b0), .Sum(out[0]), .sub(1'b0));
	
	genvar i;
	
	// create the rest of the 63 bits in the full adder
	generate 
		for (i=1; i< 64; i++) begin :s1
			adder s2 (.A(A[i]), .B(B[i]), .Cout(cout[i]), .Cin(cout[i-1]), .Sum(out[i]), .sub(1'b0));
			
		end
	endgenerate 
	
endmodule 