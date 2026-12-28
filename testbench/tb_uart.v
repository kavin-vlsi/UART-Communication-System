`timescale 1ns / 1ps

module tb_uart;

reg clk;
reg rst;
reg tx_start;
reg [7:0] data_in;

wire tx;
wire [7:0] rx_data;
wire rx_done;
wire tx_busy;

uart_top #(
    .CLK_FREQ(100),
    .BAUD_RATE(10)
) uut (
    .clk(clk),
    .rst(rst),
    .tx_start(tx_start),
    .data_in(data_in),
    .tx(tx),
    .rx_data(rx_data),
    .rx_done(rx_done),
    .tx_busy(tx_busy)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    rst = 1;
    tx_start = 0;
    data_in = 8'hA5;

    #20;
    rst = 0;

    #20;
    tx_start = 1;

    #10;
    tx_start = 0;

    wait(rx_done);

    if (rx_data == 8'hA5)
        $display("PASS: UART Loopback Successful");
    else
        $display("FAIL: Received Data Incorrect");

    $display("Transmitted = %h", data_in);
    $display("Received = %h", rx_data);

    #20;
    $finish;
end

endmodule
