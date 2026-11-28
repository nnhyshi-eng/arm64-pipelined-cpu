module forwarding (Rn, Rm, Rd, opCode, aluRegPrev, memRegPrev, prevWrite, prev2Write, forwardDa, forwardDb);

	input logic [4:0] Rn, Rm, Rd, aluRegPrev, memRegPrev;
	input logic [10:0] opCode;
	input logic prevWrite, prev2Write;
	
	// 00 = no forwarding, 01 = forward from alu (previous instr), 10 = forward from mem (two prevous instr)
	output logic [1:0] forwardDa, forwardDb;

	logic [4:0] Aa, Ab;
	logic useAa, useAb;

	always_comb begin
		Aa = Rn;
		Ab = Rm;
		useAa = 1'b0;
		useAb = 1'b0;
		
		// instructions that read Rn
		if (opCode[10:1] == 10'b1001000100 || opCode == 11'h558 || opCode == 11'h758 || 
			opCode == 11'h7C2 || opCode == 11'h7C0) begin         
			useAa = 1'b1;
		end
		
		// instructions that read Rm
		if (opCode == 11'h558 || opCode == 11'h758) begin          
			useAb = 1'b1;
			Ab = Rm;
		end
		
		// instructions that read Rd 
		if (opCode == 11'h7C0 || opCode[10:3] == 8'b10110100 || opCode == 11'h6B0) begin 
			useAb = 1'b1;
			Ab = Rd;
		end
	end
		
	// Forwarding for Rn
	always_comb begin
		forwardDa = 2'b00;
		
		if (useAa && Aa != 5'b11111) begin
			if (Aa == aluRegPrev && prevWrite) begin
				forwardDa = 2'b01;
			end else if (Aa == memRegPrev && prev2Write) begin
				forwardDa = 2'b10;
			end
		end
	end
	
	// Forwarding for Rm or Rd
	always_comb begin
		forwardDb = 2'b00;
		
		if (useAb && Ab != 5'b11111) begin
			if (Ab == aluRegPrev && prevWrite) begin
				forwardDb = 2'b01;
			end else if (Ab == memRegPrev && prev2Write) begin
				forwardDb = 2'b10;
			end
		end
	end

endmodule