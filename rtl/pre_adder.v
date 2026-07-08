module pre_adder (
// The Heartbeat and Reset
input wire clk,
input wire rst,

// The Manager's Control Signals
input wire ce_ad,          // Clock Enable for the ad_reg box
input wire [1:0] inmode,   // 2-wire instruction: 00=Bypass, 01=Add, 10=Subtract

// The numbers coming from the Loading Bay
input wire signed [24:0] a_reg,
input wire signed [24:0] d_reg,

// The final registered output
output reg signed [24:0] ad_reg


);

// This is an internal wire to hold the immediate math result 
// before the clock ticks and locks it into 'ad_reg'
reg signed [24:0] math_result;

/* 
 * PART 1: THE MATH (Combinational Logic)
 * The '@(*)' means "happen instantly whenever any input changes."
 * No waiting for the clock here!
 */
always @(*) begin
    case (inmode)
        2'b00: math_result = a_reg;             // 00: Just pass A through
        2'b01: math_result = a_reg + d_reg;     // 01: Add A and D
        2'b10: math_result = a_reg - d_reg;     // 10: Subtract D from A
        default: math_result = a_reg;           // Fallback just in case
    endcase
end

/* 
 * PART 2: THE STORAGE BOX (Sequential Logic)
 * The '@(posedge clk)' means "wait for the clock tick to save."
 */
always @(posedge clk) begin
    if (rst) begin
        ad_reg <= 25'sd0;          // Clear the box if reset is pressed
    end else if (ce_ad) begin
        ad_reg <= math_result;    // Lock in the math result when permitted
    end
end


endmodule