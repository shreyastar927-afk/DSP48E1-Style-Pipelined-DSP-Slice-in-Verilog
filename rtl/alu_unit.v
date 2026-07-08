module alu_unit (
// The three numbers coming from the MUX
input wire signed [47:0] x_out,
input wire signed [47:0] y_out,
input wire signed [47:0] z_out,

// The manager's instruction wire for what math to do
input wire [1:0] alu_sel,

// The final instant answer
output reg signed [47:0] alu_result


);

always @(*) begin
    case (alu_sel)
        2'b00: alu_result = z_out + (x_out + y_out); // Standard addition / MACC
        2'b01: alu_result = z_out - (x_out + y_out); // Subtraction
        2'b10: alu_result = x_out + y_out;           // Add X and Y only (ignore Z)
        default: alu_result = 48'sd0;                 // Fallback
    endcase
end


endmodule