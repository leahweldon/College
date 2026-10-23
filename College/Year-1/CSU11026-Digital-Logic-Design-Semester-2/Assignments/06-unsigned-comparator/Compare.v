module Compare (A, B, Y);
    input [3:0] A, B;
    output reg [5:0] Y;

    always @(*) begin
        Y[5] = (A == B);
        Y[4] = (A != B);
        Y[3] = (A > B);
        Y[2] = (A < B);
        Y[1] = (A >= B);
        Y[0] = (A <= B);
    end
endmodule
