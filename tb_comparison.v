`timescale 1ns/1ps

module tb_comparison;

    reg [3:0] A, B;
    reg [3:0] KEY;

    wire [4:0] SUM_normal;
    wire [4:0] SUM_locked;

    // Instantiate original adder
    adder4bit normal_adder (
        .A(A),
        .B(B),
        .SUM(SUM_normal)
    );

    // Instantiate locked adder
    locked_adder4bit locked_adder (
        .A(A),
        .B(B),
        .KEY(KEY),
        .SUM(SUM_locked)
    );

    initial begin
        // Input values
        A = 4'b0101; // 5
        B = 4'b0011; // 3

        // Case 1: Correct key
        KEY = 4'b1011;
        #10;
        $display("CORRECT KEY:");
        $display("Normal SUM = %d, Locked SUM = %d", SUM_normal, SUM_locked);

        // Case 2: Incorrect key
        KEY = 4'b0000;
        #10;
        $display("WRONG KEY:");
        $display("Normal SUM = %d, Locked SUM = %d", SUM_normal, SUM_locked);

        // Case 3: Another incorrect key
        KEY = 4'b1111;
        #10;
        $display("WRONG KEY:");
        $display("Normal SUM = %d, Locked SUM = %d", SUM_normal, SUM_locked);

        $stop;
    end

endmodule