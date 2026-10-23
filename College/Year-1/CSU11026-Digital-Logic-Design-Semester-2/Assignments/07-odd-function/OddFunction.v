module OddFunction (A, x, y, clk, reset_b);
    output A;
    input x, y, clk, reset_b;

    reg state;

    always @(posedge clk or negedge reset_b) begin
        if (!reset_b)
            state <= 1'b0;
        else
            state <= state ^ x ^ y;
    end

    assign A = state;
endmodule
