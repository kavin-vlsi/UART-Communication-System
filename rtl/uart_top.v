
module uart_top #(
    parameter CLK_FREQ = 50000000,
    parameter BAUD_RATE = 9600
)(
    input clk,
    input rst,
    input tx_start,
    input [7:0] data_in,

    output tx,
    output [7:0] rx_data,
    output rx_done,
    output tx_busy
);

wire baud_tick;

baud_generator #(
    .CLK_FREQ(CLK_FREQ),
    .BAUD_RATE(BAUD_RATE)
) baud_inst (
    .clk(clk),
    .rst(rst),
    .baud_tick(baud_tick)
);

uart_tx tx_inst (
    .clk(clk),
    .rst(rst),
    .baud_tick(baud_tick),
    .tx_start(tx_start),
    .data_in(data_in),
    .tx(tx),
    .tx_busy(tx_busy)
);

uart_rx #(
    .CLK_FREQ(CLK_FREQ),
    .BAUD_RATE(BAUD_RATE)
) rx_inst (
    .clk(clk),
    .rst(rst),
    .rx(tx),
    .data_out(rx_data),
    .rx_done(rx_done)
);

endmodule
