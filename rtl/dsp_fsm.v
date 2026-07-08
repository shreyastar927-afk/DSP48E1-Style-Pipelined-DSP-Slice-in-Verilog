 module dsp_fsm (
    input wire clk,
    input wire rst,
    input wire start,

    output reg ce_a, ce_b, ce_c, ce_d,
    output reg ce_ad, ce_m, ce_p,

    output reg [1:0] inmode,
    output reg [5:0] opmode,
    output reg [1:0] alu_sel
);

localparam IDLE       = 3'd0,
           LOAD_AB    = 3'd1,
           PRE_ADD    = 3'd2,
           MULTIPLY   = 3'd3,
           ACCUMULATE = 3'd4,
           DONE       = 3'd5;

reg [2:0] state, next_state;

always @(posedge clk) begin
    if (rst)
        state <= IDLE;
    else
        state <= next_state;
end

always @(*) begin
    // defaults
    ce_a = 0; ce_b = 0; ce_c = 0; ce_d = 0;
    ce_ad = 0; ce_m = 0; ce_p = 0;

    inmode = 2'b01;
    opmode = 6'b010010;
    alu_sel = 2'b00;

    next_state = state;

    case (state)
        IDLE:
            if (start)
                next_state = LOAD_AB;

        LOAD_AB: begin
            ce_a = 1;
            ce_b = 1;
            ce_c = 1;
            ce_d = 1;
            next_state = PRE_ADD;
        end

        PRE_ADD: begin
            ce_ad = 1;
            next_state = MULTIPLY;
        end

        MULTIPLY: begin
            ce_m = 1;
            next_state = ACCUMULATE;
        end

        ACCUMULATE: begin
            ce_p = 1;
            next_state = DONE;
        end

        DONE:
            if (!start)
                next_state = IDLE;

        default:
            next_state = IDLE;
    endcase
end

endmodule