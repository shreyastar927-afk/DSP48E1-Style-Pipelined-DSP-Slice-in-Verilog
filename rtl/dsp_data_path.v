module dsp_data_path (
input wire clk,
input wire rst,

// The Raw Data Inputs
input wire signed [24:0] data_a,
input wire signed [17:0] data_b,
input wire signed [47:0] data_c,
input wire signed [24:0] data_d,

// The Final Output
output wire signed [47:0] data_p,

// The Control Wires (Manually controlled by testbench for now)
input wire ce_a, ce_b, ce_c, ce_d,
input wire ce_ad, ce_m, ce_p,
input wire [1:0] inmode,
input wire [5:0] opmode,
input wire [1:0] alu_sel


);

// --- INTERNAL WIRES (The conveyor belts connecting the stations) ---
wire signed [24:0] a_reg, d_reg, ad_reg;
wire signed [17:0] b_reg;
wire signed [47:0] c_reg, p_reg;
wire signed [42:0] m_reg;
wire signed [47:0] x_out, y_out, z_out, alu_result;

// Connect the final output wire to the internal p_reg
assign data_p = p_reg;

// --- STATION 1: The Loading Bay ---
input_reg_bank stage1_inputs (
    .clk(clk), .rst(rst),
    .ce_a(ce_a), .ce_b(ce_b), .ce_c(ce_c), .ce_d(ce_d),
    .data_a(data_a), .data_b(data_b), .data_c(data_c), .data_d(data_d),
    .a_reg(a_reg), .b_reg(b_reg), .c_reg(c_reg), .d_reg(d_reg)
);

// --- STATION 1.5: The Pre-Adder ---
pre_adder stage1_preadder (
    .clk(clk), .rst(rst), .ce_ad(ce_ad), .inmode(inmode),
    .a_reg(a_reg), .d_reg(d_reg), .ad_reg(ad_reg)
);

// --- STATION 2: The Multiplier ---
multiplier stage2_mult (
    .clk(clk), .rst(rst), .ce_m(ce_m),
    .ad_reg(ad_reg), .b_reg(b_reg), .m_reg(m_reg)
);

// --- STATION 2.5: The Routing Switches ---
operand_mux stage2_mux (
    .opmode(opmode),
    .a_reg(a_reg), .b_reg(b_reg), .c_reg(c_reg),
    .m_reg(m_reg), .p_reg(p_reg),
    .x_out(x_out), .y_out(y_out), .z_out(z_out)
);

// --- STATION 2.75: The ALU (Math Unit) ---
alu_unit stage2_alu (
    .x_out(x_out), .y_out(y_out), .z_out(z_out),
    .alu_sel(alu_sel), .alu_result(alu_result)
);

// --- STATION 3: The Output Register ---
output_reg stage3_out (
    .clk(clk), .rst(rst), .ce_p(ce_p),
    .alu_result(alu_result), .p_reg(p_reg)
);


endmodule