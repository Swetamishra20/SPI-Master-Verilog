`timescale 1ns/1ps

module spi_tb;

    reg clk;
    reg rst;
    reg start;
    reg [7:0] data_in;

    wire mosi;
    wire miso;
    wire sclk;
    wire cs;
    wire busy;
    wire done;
    wire [7:0] data_out;

    // Loopback connection
    assign miso = mosi;

    // Waveform generation
    initial begin
        $dumpfile("spi_wave.vcd");
        $dumpvars(0, spi_tb);
    end

    // SPI Master
    spi_master #(
        .CLK_DIV(2)
    ) uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .data_in(data_in),
        .miso(miso),
        .mosi(mosi),
        .sclk(sclk),
        .cs(cs),
        .busy(busy),
        .done(done),
        .data_out(data_out)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test
    initial begin
        rst = 1;
        start = 0;
        data_in = 8'hA5;

        #20;
        rst = 0;

        @(negedge clk);
        start = 1;

        @(negedge clk);
        start = 0;

        wait(done == 1);

        #10;
        $display("-----------------------------");
        $display("TRANSMITTED DATA = %h", data_in);
        $display("RECEIVED DATA    = %h", data_out);
        $display("-----------------------------");

        if (data_in == data_out)
            $display("SPI LOOPBACK TEST PASSED");
        else
            $display("SPI LOOPBACK TEST FAILED");

        #20;
        $finish;
    end

endmodule