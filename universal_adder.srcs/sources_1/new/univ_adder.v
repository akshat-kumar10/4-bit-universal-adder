`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.05.2026 23:34:05
// Design Name: 
// Module Name: univ_adder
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

    // 1-Bit Full Adder Module (Building Block)
module full_adder(
    input a, 
    input b, 
    input cin,
    output sum, 
    output cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

// Top-Level 4-Bit Universal Adder (Adder-Subtractor)
module univ_adder(
    input [3:0] A, 
    input [3:0] B,
    input M,         // Mode control: 0 = Addition, 1 = Subtraction
    output [3:0] S,  // Sum/Difference output
    output Cout      // Carry out
);
    wire [3:0] B_xor; // Internal wires for the XORed B inputs
    wire c1, c2, c3;  // Internal carry wires

    // Controlled Inverters (XOR gates)
    // If M=0, B_xor = B. If M=1, B_xor = ~B (1's complement)
    assign B_xor[0] = B[0] ^ M;
    assign B_xor[1] = B[1] ^ M;
    assign B_xor[2] = B[2] ^ M;
    assign B_xor[3] = B[3] ^ M;

    // Cascade 4 Full Adders
    // The mode control 'M' acts as the initial Carry-In.
    // For subtraction (M=1), adding 1 to the 1's complement creates the 2's complement.
    full_adder fa0 (A[0], B_xor[0], M,  S[0], c1);
    full_adder fa1 (A[1], B_xor[1], c1, S[1], c2);
    full_adder fa2 (A[2], B_xor[2], c2, S[2], c3);
    full_adder fa3 (A[3], B_xor[3], c3, S[3], Cout);

endmodule
