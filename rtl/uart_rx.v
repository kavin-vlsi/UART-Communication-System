
module uart_rx #(
    parameter CLK_FREQ = 50000000,
    parameter BAUD_RATE = 9600
)(
    input clk,
    input rst,
    input rx,
    output reg [7:0] data_out,
    output reg rx_done
);

localparam integer DIVISOR = CLK_FREQ / BAUD_RATE;

localparam IDLE  = 2'd0,
           START = 2'd1,
           DATA  = 2'd2,
           STOP  = 2'd3;

reg [1:0] state;
reg [31:0] counter;
reg [2:0] bit_count;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= IDLE;
        counter <= 0;
        bit_count <= 0;
        data_out <= 0;
        rx_done <= 0;
    end
    else begin
        rx_done <= 0;

        case (state)

            IDLE: begin
                counter <= 0;
                if (!rx) begin
                    state <= START;
                end
            end

            START: begin
                if (counter == (DIVISOR/2)-1) begin
                    counter <= 0;
                    if (!rx) begin
                        state <= DATA;
                        bit_count <= 0;
                    end
                    else begin
                        state <= IDLE;
                    end
                end
                else begin
                    counter <= counter + 1'b1;
                end
            end

            DATA: begin
                if (counter == DIVISOR-1) begin
                    counter <= 0;
                    data_out[bit_count] <= rx;

                    if (bit_count == 7)
                        state <= STOP;
                    else
                        bit_count <= bit_count + 1'b1;
                end
                else begin
                    counter <= counter + 1'b1;
                end
            end

            STOP: begin
                if (counter == DIVISOR-1) begin
                    counter <= 0;
                    if (rx)
                        rx_done <= 1'b1;
                    state <= IDLE;
                end
                else begin
                    counter <= counter + 1'b1;
                end
            end

            default: state <= IDLE;

        endcase
    end
end

endmodule
