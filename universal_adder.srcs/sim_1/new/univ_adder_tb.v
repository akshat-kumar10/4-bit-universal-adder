`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.05.2026 23:34:35
// Design Name: 
// Module Name: univ_adder_tb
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




module univ_adder_tb;

    // 1. Declare testbench signals
    // Inputs are 'reg' because we drive them in the initial block
    reg [3:0] A;
    reg [3:0] B;
    reg M;

    // Outputs are 'wire' to connect to the DUT
    wire [3:0] S;
    wire Cout;

    // 2. Instantiate the Device Under Test (DUT)
    univ_adder uut (
        .A(A), 
        .B(B), 
        .M(M), 
        .S(S), 
        .Cout(Cout)
    );

    // 3. Apply Test Vectors
    initial begin
        // Setup monitoring to print outputs whenever signals change
        $display("Time | M | A    | B    | S    | Cout");
        $display("---------------------------------------");
        $monitor("%4t | %b | %4b | %4b | %4b |  %b", $time, M, A, B, S, Cout);

        // --- ADDITION TESTS (M = 0) ---
        $display("\n--- Testing Addition ---");
        M = 0; 
        
        A = 4'b0000; B = 4'b0000; #10; // 0 + 0 = 0
        A = 4'b0101; B = 4'b0011; #10; // 5 + 3 = 8
        A = 4'b0111; B = 4'b1000; #10; // 7 + 8 = 15
        A = 4'b1010; B = 4'b1010; #10; // 10 + 10 = 20 (Overflow: S=4, Cout=1)

        // --- SUBTRACTION TESTS (M = 1) ---
        $display("\n--- Testing Subtraction ---");
        M = 1;
        
        A = 4'b0101; B = 4'b0011; #10; // 5 - 3 = 2  (Cout=1 indicates positive result)
        A = 4'b1001; B = 4'b0100; #10; // 9 - 4 = 5  (Cout=1 indicates positive result)
        A = 4'b1111; B = 4'b1111; #10; // 15 - 15 = 0 (Cout=1 indicates positive result)
        
        // Edge Case: Negative Result
        // 3 - 5 = -2. In 4-bit 2's complement, -2 is represented as 1110.
        // Cout=0 indicates the result is negative.
        A = 4'b0011; B = 4'b0101; #10; 

        // End simulation
        $display("\nSimulation Complete.");
        $finish;
    end

endmodule
