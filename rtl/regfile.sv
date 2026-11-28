module regfile (ReadData1, ReadData2, WriteData, ReadRegister1, ReadRegister2, WriteRegister,
					 RegWrite, clk);
					 
	output logic [63:0] ReadData1, ReadData2;
	input logic [63:0] WriteData;
   input logic [4:0] ReadRegister1, ReadRegister2, WriteRegister;
	input logic RegWrite, clk;
	
	
	logic [31:0]dec_out;
	logic [31:0][63:0] reg_out;
	
	// create 5:32 decoder
	// RegWrtie enable signal
	// WriteRegister select input lines
	// dec_out as temp holder
	dec5_32 d5_32 (.sel(WriteRegister), .en(RegWrite), .out(dec_out));
	
	genvar i;
	generate 
		for (i=0; i<31; i++) begin : reg32
			// create 31 registers
			// WriteDats is input
			// enable signal from decoder out
			// out is 64 bit registers
			register regs (.in(WriteData), .en(dec_out[i]), .out(reg_out[i]), .clk(clk), .reset(1'b0));
			
		end
	endgenerate
	
	// last register (32) is always 0
	assign reg_out[31] = 64'b0;
	
	// connect two 64X31:1 muxes to all registers
	mux64_32 m2(.read_data(ReadData2), .reg_in(reg_out), .read_reg(ReadRegister2));
	mux64_32 m1(.read_data(ReadData1), .reg_in(reg_out), .read_reg(ReadRegister1));
	
	
endmodule 


