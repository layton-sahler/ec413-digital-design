`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/26/2026 07:26:47 PM
// Design Name: 
// Module Name: Pipeline
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Pipeline #(
    parameter DATA_WIDTH = 32,
    parameter REG_SELECT_WIDTH = 5
)(
    input [DATA_WIDTH - 1: 0] InstrIn,
    input Reset,
    input Clk,
    output [31:0] ALUOut
);

/*---------IMSTRUCTION FIELDS---------*/
    wire [4:0] S1_WS;       //write select (destination)
    wire [4:0] S1_RS1;      //Read select 1
    wire [4:0] S1_RS2;      //Read select 2
    wire [15:0] S1_IMM;     //Immediate (or register for r type)
    wire [2:0] S1_ALUOp;       //ALU opcode
    wire S1_WE;             //Indicator of No output ALSO write enable
    wire S1_DataSrc;        //0=reg, 1=immediate (I/R type indicator)

/*---------IMTERMEDIATE FIELDS--------*/
    wire [4:0] S2_WS;       //Write select second stage
    wire [31:0] S2_RD1;     //Read Data 1 from output reg
    wire [31:0] S2_RD2;     //Read Data 2 from output reg
    wire [31:0] RF_RD1, RF_RD2; //Read data 1 and 2 from reg file
    wire [2:0] S2_ALUOp;        //stage 2 alu reg
    wire [15:0] S2_IMM;
    wire S2_WE;
    wire S2_DataSrc;
    wire [31:0] S3_Operand2; //mux output
    wire [31:0] ALU_Result;
    wire [31:0] ALU_OUT;
    wire [4:0] S3_WS;
    wire S3_WE;
        
/*---------ASSIGN INITIAL VALUES TO REGISTERS--------*/
    assign S3_Operand2 = S2_DataSrc ? {16'b0, S2_IMM} : S2_RD2; //zero sign extend the immediate if the data source is 1, else use the second register.
    assign ALUOut = ALU_OUT;
        
//Write select reg
    nbit_reg #(5) reg_WS(
        .nD(InstrIn[25:21]),    //input the write select or destination
        .Write(1'b1),           //always set to 1'b1 so that the registers are working
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S1_WS)
    );

//Read select 1
    nbit_reg #(5) reg_RS1(
        .nD(InstrIn[20:16]),    //Read sel 1
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S1_RS1)             //output to stage one read select 1
    );

//Read select 2 (same thing as 1 with different input bits)
    nbit_reg #(5) reg_RS2(
        .nD(InstrIn[15:11]),
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S1_RS2)
    );

//Immediate register
    nbit_reg #(16) reg_IMM(
        .nD(InstrIn[15:0]),
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S1_IMM)
    );

//ALU opcode register
    nbit_reg #(3) reg_ALUOp(
        .nD(InstrIn[28:26]),    //3 bit select
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S1_ALUOp)       //output to alu stage 1 wire
    );

//Write enable
    nbit_reg #(1) reg_WE(
        .nD(InstrIn[30]),
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S1_WE)
    );

//Data source/I vs R form
    nbit_reg #(1) reg_DS(
        .nD(InstrIn[29]),
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S1_DataSrc) //0 = reg, 1 = Immediate
    );
    
//Immediate register for stage 2
    nbit_reg #(16) reg_IMM2(
        .nD(S1_IMM),
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S2_IMM)
    );

    
//ALU opcode register for stage 2
    nbit_reg #(3) reg_ALUOp2(
        .nD(S1_ALUOp),    //3 bit select
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S2_ALUOp)       //output to alu stage 1 wire
    );


//Write select reg for stage 2
    nbit_reg #(5) reg_WS2(
        .nD(S1_WS),             //input the write select or destination
        .Write(1'b1),           //always set to 1'b1 so that the registers are working
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S2_WS)
    );

//Data source/I vs R form
    nbit_reg #(1) reg_DS2(
        .nD(S1_DataSrc),
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S2_DataSrc) //0 = reg, 1 = Immediate
    );
    
//Write enable for stage 2
    nbit_reg #(1) reg_WE2(
        .nD(S1_WE),
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S2_WE)
    );

//ALU output register
    nbit_reg alu_out(
        .nD(ALU_Result),
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(ALU_OUT)
    );
    
//Write select reg for stage 3
    nbit_reg #(5) reg_WS3(
        .nD(S2_WS),             //input the write select or destination
        .Write(1'b1),           //always set to 1'b1 so that the registers are working
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S3_WS)
    );    

//Write enable for stage 3
    nbit_reg #(1) reg_WE3(
        .nD(S2_WE),
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S3_WE)
    );

//the alu
    Ideal_ALU alu_inst(
        .R2(S2_RD1),
        .R3(S3_Operand2),       //takes mux output
        .ALUOp(S2_ALUOp),
        .R1(ALU_Result)
    );

//The register file (32 bits)
    nbit_register_file reg_inst(
        .WriteData(ALU_OUT),
        .ReadSelect1(S1_RS1),
        .ReadSelect2(S1_RS2),
        .WriteSelect(S3_WS),
        .WriteEnable(S3_WE),
        .Reset(Reset),
        .Clk(Clk),

        .ReadData1(RF_RD1),
        .ReadData2(RF_RD2)
    );
    
    nbit_reg reg_RF_RD1(
        .nD(RF_RD1),
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S2_RD1)
    );

    nbit_reg reg_RF_RD2(
        .nD(RF_RD2),
        .Write(1'b1),
        .Reset(Reset),
        .Clk(Clk),
        .nQ(S2_RD2)
    );    

endmodule
