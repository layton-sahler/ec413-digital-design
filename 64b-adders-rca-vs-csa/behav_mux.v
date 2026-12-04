`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/20/2026 02:45:33 PM
// Design Name: 
// Module Name: behav_mux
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


module behav_mux(
    input [7:0] in,
    input [2:0] sel,    //op code
    output out
    );
    
    assign out = in[sel];
    
endmodule