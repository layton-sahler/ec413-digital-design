`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/27/2026 08:00:02 PM
// Design Name: 
// Module Name: PiplineTest_step3_TB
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


module PiplineTest_step3_TB;
 
    reg [31:0] InstrIn;
    reg        Reset;
    reg        Clk;
    reg [4:0]  WB_WS;      // S3_WS
    reg        WB_WE;      // S3_WE
    reg [31:0] WB_Data;    // S3_ALUOut
 
    integer errors;        // number of failed checks
 
    Pipeline uut (
        .InstrIn(InstrIn),
        .Reset(Reset),
        .Clk(Clk),
        .WB_WS(WB_WS),
        .WB_WE(WB_WE),
        .WB_Data(WB_Data)
    );
 
    // 10 ns clock period
    always #5 Clk = ~Clk;
    
     initial begin
        // reset = 1, initialize
        Clk     = 0;
        Reset   = 1;
        InstrIn = 0;
        WB_WS   = 0;
        WB_WE   = 0;
        WB_Data = 0;
        #16 Reset = 0;          // 2 clock edges (5, 15 ns), then 1 ns
    
        //write first and last registers (r0, r31), read both
        WB_WS = 5'd0;  WB_Data = 32'h000000FF; WB_WE = 1;
        #10;
        WB_WS = 5'd31; WB_Data = 32'h0000000F;
        #10;
        WB_WE = 0;
        InstrIn = {6'b0, 5'd0, 5'd0, 5'd31, 11'b0};
        #20;
    
        //WriteEnable = 0, r1 must not change
        WB_WS = 5'd1; WB_Data = 32'hDEADBEEF; WB_WE = 0;
        #10;
        InstrIn = {6'b0, 5'd0, 5'd1, 5'd0, 11'b0};
        #20;
    
        //registers never written (r10, r20) read 0
        InstrIn = {6'b0, 5'd0, 5'd10, 5'd20, 11'b0};
        #20;

        $finish;
    end

endmodule