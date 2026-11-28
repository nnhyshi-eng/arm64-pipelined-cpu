`timescale 1ns/10ps
module controlLogic (opCode, zero, negativeFlag, overflowFlag, Reg2Loc, ALUSrc, Mem2Reg, RegWrite, MemWrite, BrTaken, ALUOp, 
		BrLink, Inter, R30, LessThan, Reg2PC, flagWrite);
		
	output logic Reg2Loc, ALUSrc, Mem2Reg, RegWrite, MemWrite, BrTaken, 
		BrLink, Inter, R30, LessThan, Reg2PC;
		
	output logic [2:0] ALUOp;
	input logic [10:0] opCode;
	input logic zero, negativeFlag, overflowFlag;
	output logic flagWrite;
	
	
	// create control logic for BRTaken, for BLT instructionS
	// flagwrite only true for ADD and SUB instructions, since it sets off the flags
	// BLT uses previous cycles flag coniditions
	logic BLTCondition;
	xor #0.05 s1 (BLTCondition, negativeFlag, overflowFlag);
	
	
	
	// creates all the control logic based on the instruction
	always_comb begin
		casex (opCode) 
		// change br link control signals?
			// branch
			11'b000101xxxxx: begin
				Reg2Loc = 1'bx;
				ALUSrc = 1'bx;
				Mem2Reg = 1'b0;
				RegWrite = 1'b0;
				MemWrite = 1'b0;
				BrTaken = 1'b1;
				ALUOp = 3'bxxx;
				BrLink = 1'bx;
				Inter = 1'bx;
				R30 = 1'bx;
				LessThan = 1'b0; 
				Reg2PC = 1'b0;
				flagWrite = 1'b0;
			end
			
			// ADDI
			11'b1001000100x: begin
				Reg2Loc = 1'bx;
				ALUSrc = 1'b1;
				Mem2Reg = 1'b0;
				RegWrite = 1'b1;
				MemWrite = 1'b0;
				BrTaken = 1'b0;
				ALUOp = 3'b010; // addition
				BrLink = 1'b0;
				Inter = 1'b0;
				R30 = 1'b0;
				LessThan = 1'bx;
				Reg2PC = 1'b0;
				flagWrite = 1'b0;
			end
			
			// ADDS 
			11'h558: begin
				Reg2Loc = 1'b0;
				ALUSrc = 1'b0;
				Mem2Reg = 1'b0;
				RegWrite = 1'b1;
				MemWrite = 1'b0;
				BrTaken = 1'b0;
				ALUOp = 3'b010; // addition
				BrLink = 1'b0;
				Inter = 1'bx;
				R30 = 1'b0;
				LessThan = 1'bx; 
				Reg2PC = 1'b0;
				flagWrite = 1'b1;
			end
			
			// SUBS
			11'h758: begin
				Reg2Loc = 1'b0;
				ALUSrc = 1'b0;
				Mem2Reg = 1'b0;
				RegWrite = 1'b1;
				MemWrite = 1'b0;
				BrTaken = 1'b0;
				ALUOp = 3'b011; // subtraction
				BrLink = 1'b0;
				Inter = 1'bx;
				R30 = 1'b0;
				LessThan = 1'bx; 
				Reg2PC = 1'b0;
				flagWrite = 1'b1;
			end
			
			// B.LT
			11'b01010100xxx: begin
				Reg2Loc = 1'bx;
				ALUSrc = 1'bx;
				Mem2Reg = 1'b0;
				RegWrite = 1'b0;
				MemWrite = 1'b0;
				BrTaken = BLTCondition; // negative flag XOR overflow
				ALUOp = 3'bxxx; // dont care
				BrLink = 1'bx;
				Inter = 1'bx;
				R30 = 1'bx;
				LessThan = 1'b1; 
				Reg2PC = 1'b0;
				flagWrite = 1'b0;
			end
			
			// BL
			11'b100101xxxxx: begin 
				Reg2Loc = 1'bx;
				ALUSrc = 1'bx;
				Mem2Reg = 1'b0;
				RegWrite = 1'b1;
				MemWrite = 1'b0;
				BrTaken = 1'b1;
				ALUOp = 3'bxxx; // dont care
				BrLink = 1'b1;
				Inter = 1'bx;
				R30 = 1'b1;
				LessThan = 1'b0; 
				Reg2PC = 1'b0;
				flagWrite = 1'b0;
			end
			
			// BR
			11'h6B0: begin			
				Reg2Loc = 1'b1;
				ALUSrc = 1'bx;
				Mem2Reg = 1'b0;
				RegWrite = 1'b0;
				MemWrite = 1'b0;
				BrTaken = 1'bx;
				ALUOp = 3'bxxx; // dont care
				BrLink = 1'bx;
				Inter = 1'bx;
				R30 = 1'bx;
				LessThan = 1'bx; 
				Reg2PC = 1'b1;
				flagWrite = 1'b0;
			end
			
			// CBZ
			11'b10110100xxx: begin
				Reg2Loc = 1'b1;
				ALUSrc = 1'b0;
				Mem2Reg = 1'b0;
				RegWrite = 1'b0;
				MemWrite = 1'b0;
				BrTaken = zero; // zero flag
				ALUOp = 3'b000; // bypass b
				BrLink = 1'bx;
				Inter = 1'bx;
				R30 = 1'bx;
				LessThan = 1'b1; 
				Reg2PC = 1'b0;
				flagWrite = 1'b0;
			end
			
			//LDUR
			11'h7c2: begin
				Reg2Loc = 1'bx;
				ALUSrc = 1'b1;
				Mem2Reg = 1'b1;
				RegWrite = 1'b1;
				MemWrite = 1'b0;
				BrTaken = 1'b0;
				ALUOp = 3'b010; // addition
				BrLink = 1'bx;
				Inter = 1'b1;
				R30 = 1'b0;
				LessThan = 1'bx; 
				Reg2PC = 1'b0;
				flagWrite = 1'b0;
			end
			
			// STUR
			11'h7c0: begin
				Reg2Loc = 1'b1;
				ALUSrc = 1'b1;
				Mem2Reg = 1'b0;
				RegWrite = 1'b0;
				MemWrite = 1'b1;
				BrTaken = 1'b0;
				ALUOp = 3'b010; // addition
				BrLink = 1'bx;
				Inter = 1'b1;
				R30 = 1'bx;
				LessThan = 1'bx; 
				Reg2PC = 1'b0;
				flagWrite = 1'b0;
			end 
			
			default: begin
            Reg2Loc = 1'b0;
            ALUSrc = 1'b0;
            Mem2Reg = 1'b0;
            RegWrite = 1'b0;
            MemWrite = 1'b0;
            BrTaken = 1'b0;
            ALUOp = 3'b000;
            BrLink = 1'b0;
            Inter = 1'b0;
            R30 = 1'b0;
            LessThan = 1'b0;
            Reg2PC = 1'b0;
				flagWrite = 1'b0;
        end
		  
		endcase
	end
endmodule 



module controlLogic_testbench();
	logic [10:0] opCode;
	logic zero, negativeFlag, overflowFlag, flagWrite;
	logic Reg2Loc, ALUSrc, Mem2Reg, RegWrite, MemWrite;
	logic BrTaken, BrLink, Inter, R30, LessThan, Reg2PC;
	logic [2:0] ALUOp;
	
	controlLogic dut (.*);
	
	initial begin
		zero = 0;
		negativeFlag = 0;
		overflowFlag = 0;
		
		// B
		opCode = 11'b00010100000; #10;
		
		// ADDI
		opCode = 11'b10010001000; #10;
		
		// ADDS
		opCode = 11'h558; #10;
		
		// SUBS
		opCode = 11'h758; #10;
		
		// B.LT (not taken)
		opCode = 11'b01010100000; #10;
		
		// B.LT (taken)
		negativeFlag = 1; #10;
		
		// BL
		opCode = 11'b10010100000; #10;
		
		// BR
		opCode = 11'h6B0; #10;
		
		// CBZ (not taken)
		zero = 0;
		opCode = 11'b10110100000; #10;
		
		// CBZ (taken)
		zero = 1; #10;
		
		// LDUR
		opCode = 11'h7C2; #10;
		
		// STUR
		opCode = 11'h7C0; #10;
		
		$stop;
	end
endmodule
