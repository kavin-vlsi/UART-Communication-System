
module uart_tx (
    input clk,
    input rst,
    input tx_start,
    input [7:0] data_in,
    output reg tx,
    output reg tx_busy
);

reg [3:0] bit_count;
reg [7:0] tx_data;
reg [2:0] state;

localparam IDLE  = 3'd0,
           START = 3'd1,
           DATA  = 3'd2,
           STOP  = 3'd3;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        state     <= IDLE;
        tx        <= 1'b1;
        tx_busy   <= 1'b0;
        bit_count <= 0;
        tx_data   <= 0;
    end
    else begin
        case (state)

            IDLE: begin
                tx      <= 1'b1;
                tx_busy <= 1'b0;
                if (tx_start) begin
                    tx_data <= data_in;
                    tx_busy <= 1'b1;
                    state   <= START;
                end
            end

            START: begin
                tx <= 1'b0;
                state <= DATA;
                bit_count <= 0;
            end

            DATA: begin
                tx <= tx_data[bit_count];
                if (bit_count == 7) begin
                    state <= STOP;
                end
                else begin
                    bit_count <= bit_count + 1'b1;
                end
            end

            STOP: begin
                tx <= 1'b1;
                tx_busy <= 1'b0;
                state <= IDLE;
            end

            default: state <= IDLE;

        endcase
    end
end

endmodule
