`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/06/2026 03:44:17 PM
// Design Name: 
// Module Name: FA_64b_CSA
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


module FA_delayCSA64(a, b, c_in, sum, c_out);
    input[63:0] a, b;       //declare a and b as 64 bit numbers
    input c_in;         //carry in is 1 bit
    output[63:0] sum;       //sum is 64 bits
    output c_out;           //carry out is 1 bit
    wire carry;             //for first FA c_out and mux selection
    wire carry0;
    wire carry1;
    wire[31:0] sumcar0;
    wire[31:0] sumcar1;
    
    
    FA_delay32b FA1(
        .a(a[31:0]),
        .b(b[31:0]),
        .c_in(c_in),
        .sum(sum[31:0]),
        .c_out(carry)
    );

    FA_delay32b FA2(
        .a(a[63:32]),
        .b(b[63:32]),
        .c_in(0),
        .sum(sumcar0),
        .c_out(carry0)
    );

    FA_delay32b FA3(
        .a(a[63:32]),
        .b(b[63:32]),
        .c_in(1),
        .sum(sumcar1),
        .c_out(carry1)
    );

    assign sum[63:32] = carry ? sumcar1 : sumcar0;      
    assign c_out = carry ? carry1 : carry0;
endmodule
