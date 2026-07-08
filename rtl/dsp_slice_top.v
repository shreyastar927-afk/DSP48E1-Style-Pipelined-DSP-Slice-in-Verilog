module dsp_slice_top (
    input wire clk,
    input wire rst,
    input wire start,

    input wire signed [24:0] data_a,
    input wire signed [17:0] data_b,
    input wire signed [47:0] data_c,
    input wire signed [24:0] data_d,

    output wire signed [47:0] data_p
);

wire ce_a, ce_b, ce_c, ce_d;
wire ce_ad, ce_m, ce_p;
wire [1:0] inmode;
wire [1:0] alu_sel;
wire [5:0] opmode;

dsp_fsm fsm_inst (
    .clk(clk),
    .rst(rst),
    .start(start),

    .ce_a(ce_a),
    .ce_b(ce_b),
    .ce_c(ce_c),
    .ce_d(ce_d),
    .ce_ad(ce_ad),
    .ce_m(ce_m),
    .ce_p(ce_p),

    .inmode(inmode),
    .opmode(opmode),
    .alu_sel(alu_sel)
);

dsp_data_path dp_inst (
    .clk(clk),
    .rst(rst),

    .data_a(data_a),
    .data_b(data_b),
    .data_c(data_c),
    .data_d(data_d),

    .data_p(data_p),

    .ce_a(ce_a),
    .ce_b(ce_b),
    .ce_c(ce_c),
    .ce_d(ce_d),
    .ce_ad(ce_ad),
    .ce_m(ce_m),
    .ce_p(ce_p),

    .inmode(inmode),
    .opmode(opmode),
    .alu_sel(alu_sel)
);

endmodule