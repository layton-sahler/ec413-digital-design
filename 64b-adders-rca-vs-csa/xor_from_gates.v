`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/20/2026 03:01:52 PM
// Design Name: 
// Module Name: xor_from_gates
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


module xor_from_gates (
    input  a,    // first input
    input  b,    // second input
    output c     // a XOR b
);
    wire nand_ab;   // ~(a & b)
    wire or_ab;     // a | b
    wire and_ab;    // a & b

    and (and_ab, a, b);
    not (nand_ab, and_ab);
    or  (or_ab, a, b);
    and (c, or_ab, nand_ab);
endmodule