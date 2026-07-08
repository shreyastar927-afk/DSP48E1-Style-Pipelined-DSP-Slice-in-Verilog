

module tb_dsp_top;

reg clk, rst, start;
reg signed [24:0] data_a, data_d;
reg signed [17:0] data_b;
reg signed [47:0] data_c;
wire signed [47:0] data_p;

// Instantiate the full top-level DSP slice
dsp_slice_top my_full_chip (
    .clk(clk),
    .rst(rst),
    .start(start),
    .data_a(data_a),
    .data_b(data_b),
    .data_c(data_c),
    .data_d(data_d),
    .data_p(data_p)
);

// Clock generation: 10ns period
always #5 clk = ~clk;

initial begin
    // Generate waveform file
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_dsp_top);

    // Initial values
    clk = 0;
    rst = 1;
    start = 0;

    data_a = 0;
    data_b = 0;
    data_c = 0;
    data_d = 0;

    // Live monitor
    $monitor("Time=%0t | Start=%b | A=%d | B=%d | P=%d",
              $time, start, data_a, data_b, data_p);

    // Hold reset for one clock cycle
   #10 rst = 0;

data_a = 25'd10;
data_d = 25'd2;
data_b = 18'd5;
data_c = 48'd0;

#10 start = 1;
#10 start = 0;

#60;

if(data_p == 48'sd60)
    $display("PASS");
else
    $display("FAIL");

#20;
$finish;

    $finish;
end

endmodule
