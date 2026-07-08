module multiplier (
// Clock and Reset
input wire clk,
input wire rst,

// Clock Enable from the manager
input wire ce_m,

// The inputs coming from previous stages
input wire signed [24:0] ad_reg, // 25-bit number from the Pre-Adder
input wire signed [17:0] b_reg,  // 18-bit number straight from the Loading Bay

// The output box (43 bits total to prevent overflow: 25 + 18 = 43)
output reg signed [42:0] m_reg


);

// Internal wire to hold the instant math result
wire signed [42:0] mult_result;

// PART 1: THE MATH (Combinational)
// The '*' symbol in Verilog does exactly what you think it does!
assign mult_result = ad_reg * b_reg;

// PART 2: THE STORAGE BOX (Sequential)
always @(posedge clk) begin
    if (rst) begin
        m_reg <= 43'sd0;          // Clear the box on reset
    end else if (ce_m) begin
        m_reg <= mult_result;    // Lock in the product when permitted
    end
end


endmodule