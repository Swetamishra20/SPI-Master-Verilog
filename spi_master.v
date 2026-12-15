module spi_master #(
    parameter CLK_DIV = 2
)(
    input wire clk,
    input wire rst,
    input wire start,
    input wire [7:0] data_in,
    input wire miso,

    output reg mosi,
    output reg sclk,
    output reg cs,
    output reg busy,
    output reg done,
    output reg [7:0] data_out
);

    reg [7:0] tx_shift;
    reg [7:0] rx_shift;
    reg [2:0] bit_count;
    reg [15:0] clk_count;

    always @(posedge clk or posedge rst)
    begin
        if (rst)
        begin
            mosi <= 1'b0;
            sclk <= 1'b0;
            cs <= 1'b1;
            busy <= 1'b0;
            done <= 1'b0;
            data_out <= 8'b0;

            tx_shift <= 8'b0;
            rx_shift <= 8'b0;
            bit_count <= 0;
            clk_count <= 0;
        end
        else
        begin
            done <= 1'b0;

            if (!busy && start)
            begin
                tx_shift <= data_in;
                rx_shift <= 0;
                bit_count <= 7;
                clk_count <= 0;

                mosi <= data_in[7];
                sclk <= 0;
                cs <= 0;
                busy <= 1;
            end

            else if (busy)
            begin
                if (clk_count == CLK_DIV - 1)
                begin
                    clk_count <= 0;
                    sclk <= ~sclk;

                    if (sclk == 0)
                    begin
                        rx_shift <= {rx_shift[6:0], miso};
                    end

                    else
                    begin
                        if (bit_count == 0)
                        begin
                            data_out <= rx_shift;
                            cs <= 1;
                            busy <= 0;
                            done <= 1;
                            mosi <= 0;
                        end
                        else
                        begin
                            bit_count <= bit_count - 1;
                            tx_shift <= {tx_shift[6:0], 1'b0};
                            mosi <= tx_shift[6];
                        end
                    end
                end

                else
                begin
                    clk_count <= clk_count + 1;
                end
            end
        end
    end

endmodule