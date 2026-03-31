module test();

wire clk_wire;
wire rstn_wire;
wire [23:0] nr_wire;
wire pulse_wire;
wire led_wire;
wire rosu_masini_wire;
wire galben_masini_wire;
wire verde_masini_wire;
wire rosu_pietoni_wire;
wire verde_pietoni_wire;
wire buton_wire;

clk_gen clk_gen_1 (
    .clk(clk_wire),
    .rstn(rstn_wire),
    .buton(buton_wire)
);

semafor semafor_1 (
    .clk(clk_wire),
    .rstn(rstn_wire),
    .nr(nr_wire),
    .pulse(pulse_wire),
    .led(led_wire),
    .rosu_masini(rosu_masini_wire),
    .galben_masini(galben_masini_wire),
    .verde_masini(verde_masini_wire),
    .rosu_pietoni(rosu_pietoni_wire),
    .verde_pietoni(verde_pietoni_wire),
    .buton(buton_wire)
);

endmodule