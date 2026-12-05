`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/19/2026 04:55:29 PM
// Design Name: 
// Module Name: param_reg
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


module param_reg #(
//parameter for the width of the register
    parameter n = 32
    )(
    input [n-1:0] A,        //new value of the register
    input clk,              //clk to pass to dffs and determine when the reg value changes
    output [n-1:0] result   //output value
    );
    
    
    genvar i;
    generate
        for(i=0;i<n;i=i+1) begin: DFF       //loop through and instantiate n dffs
        dff dff_inst(
            .d(A[i]),                       //new value at reg location i
            .clk(clk),                      //clk to sync timings
            .q(result[i])                   //put the output in results
        );
        end
    endgenerate

endmodule
