module locked_adder4bit (
    input [3:0] A,
    input [3:0] B,
    input [3:0] KEY,
    output [4:0] SUM
);

    wire [4:0] correct_sum;
    wire key_match;

    // Define the correct key
    parameter SECRET_KEY = 4'b1011;

    // Check if key matches
    assign key_match = (KEY == SECRET_KEY);

    // Normal operation
    assign correct_sum = A + B;

    // If key is correct → pass correct output
    // If key is wrong → corrupt output
    assign SUM = key_match ? correct_sum : (correct_sum ^ 5'b10101);

endmodule