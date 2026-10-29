module AdderSub (sum_diff, carry, A, B, select);
    output [3:0] sum_diff;
    output carry;
    input [3:0] A, B;
    input select;

    wire [3:0] operand_b;
    wire [4:0] result;

    assign operand_b = B ^ {4{select}};
    assign result = {1'b0, A} + {1'b0, operand_b} + select;
    assign {carry, sum_diff} = result;
endmodule
