`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/07/2026 06:50:21 PM
// Design Name: 
// Module Name: FA_delay64bRCA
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

module FA_delay64bRCA(a, b, c_in, c_out, sum);
    input c_in; //cin is one bit
    input[63:0] a, b; //a and b are 64 bits
    output c_out; // c_out is one bit
    output[63:0] sum; // sum is 64 bits
    wire[16:0] c; // 17 bits of carry
    assign c[0] = c_in; //initialize first carry bit
    assign c_out = c[16]; //declare output carry
    
    genvar i;       //declare a counting variable
    
    generate
        for(i=0; i<16; i=i+1) begin: gen_FA     //loop 16 times, generate a unique name for each instatiation of the 4 bit FA
            FA_delay4bit FA4(                //instantiate 4 bit FA
                .a(a[i*4 +: 4]),        //find the i*4th bit, and take 4 bits going upwards. starts with first 4 bits, and increases with each FA by 4
                .b(b[i*4 +: 4]),        //same idea
                .c_in(c[i]),            //c only needs to increment by 1 each time because there is one per FA
                .c_out(c[i+1]),
                .sum(sum[i*4 +: 4])
            );
        end
    endgenerate
endmodule