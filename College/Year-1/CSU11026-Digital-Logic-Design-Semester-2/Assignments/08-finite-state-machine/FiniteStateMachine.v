module FiniteStateMachine (out_z, in_x, in_y, clk, reset_b);
    output out_z;
    input in_x, in_y, clk, reset_b;

    reg [1:0] state;
    reg [1:0] next_state;

    parameter S0 = 2'b00;
    parameter S1 = 2'b01;
    parameter S2 = 2'b10;
    parameter S3 = 2'b11;

    always @(posedge clk or negedge reset_b) begin
        if (!reset_b)
            state <= S0;
        else
            state <= next_state;
    end

    always @(*) begin
        case (state)
            S0: begin
                case ({in_x, in_y})
                    2'b00, 2'b01: next_state = S0;
                    2'b10:        next_state = S3;
                    2'b11:        next_state = S1;
                    default:      next_state = S0;
                endcase
            end

            S1: begin
                case ({in_x, in_y})
                    2'b00, 2'b01: next_state = S0;
                    2'b10, 2'b11: next_state = S2;
                    default:      next_state = S0;
                endcase
            end

            S2: begin
                case ({in_x, in_y})
                    2'b00, 2'b01: next_state = S0;
                    2'b10, 2'b11: next_state = S3;
                    default:      next_state = S0;
                endcase
            end

            S3: begin
                case ({in_x, in_y})
                    2'b00, 2'b01: next_state = S0;
                    2'b10, 2'b11: next_state = S3;
                    default:      next_state = S0;
                endcase
            end

            default: next_state = S0;
        endcase
    end

    assign out_z = state[1];
endmodule
