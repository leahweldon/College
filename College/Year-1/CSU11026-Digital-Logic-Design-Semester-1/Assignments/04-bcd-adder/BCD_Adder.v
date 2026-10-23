module FourBitAdder (Sum, Carry_out, A, B, Carry_in);
    output [3:0] Sum;
    output Carry_out;
    input [3:0] A, B;
    input Carry_in;

    assign {Carry_out, Sum} = {1'b0, A} + {1'b0, B} + Carry_in;
endmodule

module BCD_Adder (Sum, Carry_out, Addend, Augend, Carry_in);
    output [3:0] Sum;
    output Carry_out;
    input [3:0] Addend, Augend;
    input Carry_in;

    wire [3:0] binary_sum;
    wire [3:0] correction;
    wire first_carry;
    wire second_carry;
    wire needs_correction;

    FourBitAdder ADD1 (
        .Sum(binary_sum),
        .Carry_out(first_carry),
        .A(Addend),
        .B(Augend),
        .Carry_in(Carry_in)
    );

    assign needs_correction =
        first_carry | (binary_sum[3] & (binary_sum[2] | binary_sum[1]));
    assign correction = needs_correction ? 4'b0110 : 4'b0000;

    FourBitAdder ADD2 (
        .Sum(Sum),
        .Carry_out(second_carry),
        .A(binary_sum),
        .B(correction),
        .Carry_in(1'b0)
    );

    assign Carry_out = first_carry | second_carry;
endmodule
