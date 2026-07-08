module operand_mux (
// The manager's instruction wire
input wire [5:0] opmode,

// The available data boxes to choose from
input wire signed [24:0] a_reg,
input wire signed [17:0] b_reg,
input wire signed [47:0] c_reg,
input wire signed [42:0] m_reg,
input wire signed [47:0] p_reg,

// The chosen outputs going to the ALU
output reg signed [47:0] x_out,
output reg signed [47:0] y_out,
output reg signed [47:0] z_out


);

// X MUX (Controlled by opmode bits 1 and 0)
// X MUX
always @(*) begin
    case (opmode[1:0])
        2'b00: x_out = 48'sd0;
        2'b01: x_out = {{5{a_reg[24]}}, a_reg, b_reg};
        2'b10: x_out = {{5{m_reg[42]}}, m_reg};
        default: x_out = 48'sd0;
    endcase
end

// Y MUX
always @(*) begin
    case (opmode[3:2])
        2'b00: y_out = 48'sd0;
        2'b01: y_out = {{5{m_reg[42]}}, m_reg};
        2'b10: y_out = c_reg;
        default: y_out = 48'sd0;
    endcase
end

// Z MUX
always @(*) begin
    case (opmode[5:4])
        2'b00: z_out = 48'sd0;
        2'b01: z_out = p_reg;
        2'b10: z_out = c_reg;
        default: z_out = 48'sd0;
    endcase
end


endmodule