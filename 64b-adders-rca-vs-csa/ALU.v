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

module ALU #(parameter n = 32)(
    input  [n-1:0] R2, R3,
    input          clk,
    input  [2:0]   ALUOp,
    output [n-1:0] R0
);
    localparam OP_MOV = 3'b000;     //move r2 into r3
    localparam OP_NOT = 3'b001;       //r2 not
    localparam OP_ADD = 3'b010;       //addition
    localparam OP_SUB = 3'b011;       //subtract
    localparam OP_OR = 3'b100;        // OR r0, r2, r3
    localparam OP_AND = 3'b101;       //AND r0, r2, r3
    localparam OP_SLT = 3'b110;       //set less than
    
    
    wire [n-1:0] R1;     // ALU output, goes to the register
    wire [n:0]   c;      // carry chain

    assign c[0] = (ALUOp == OP_SUB);   // +1 for subtraction

    genvar i;
    generate
        for (i = 0; i < n; i = i + 1) begin : slice_gen
            alu_slice slice_inst (
                .a(R2[i]), .b(R3[i]), .c_in(c[i]),
                .op(ALUOp),
                .result(R1[i]), .c_out(c[i+1])
            );
        end
    endgenerate

    param_reg #(.n(n)) register_inst (.A(R1), .clk(clk), .result(R0));
endmodule