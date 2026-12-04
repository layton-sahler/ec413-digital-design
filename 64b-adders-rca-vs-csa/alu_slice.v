`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/20/2026 02:59:16 PM
// Design Name: 
// Module Name: alu_slice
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


module alu_slice(
    input a,
    input b,
    input c_in,
    input [2:0] op,
    output result,
    output c_out
    );
    wire n_op2; // ~op[2]
    wire is_sub;    // 1 when op = 011
    wire b_eff;     // b or ~b when subtracting (b effective)
    wire sum;
    wire not_out, or_out, and_out;
    
    
    // is_sub = ~op[2] & op[1] & op[0]
    not (n_op2, op[2]);
    and (is_sub, n_op2, op[1], op[0]);

    // flip b only for SUB
    xor_from_gates b_flip (.a(b), .b(is_sub), .c(b_eff));

    // adder (serves both ADD and SUB)
    FA_str fa_inst (.a(a), .b(b_eff), .c_in(c_in), .sum(sum), .c_out(c_out));

    // not_out
    not (not_out, a);
    
    // or_out
    or (or_out, a, b);
    
    // and_out
    and (and_out, a, b);
    
    // mux: position in the vector = opcode value
    behav_mux mux_inst (
        .in({1'b0, 1'b0, and_out, or_out, sum, sum, not_out, a}),
        .sel(op),
        .out(result)
    );
    
endmodule
