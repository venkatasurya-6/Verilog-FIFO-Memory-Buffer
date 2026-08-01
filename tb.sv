`timescale 1ns/1ps

module fifo_tb;

reg clk;
reg rst;
reg wr_en;
reg rd_en;
reg [7:0] data_in;

wire [7:0] data_out;
wire full;
wire empty;

// Instantiate FIFO
fifo uut (
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

// Generate clock
always #5 clk = ~clk;

// Waveform generation
initial begin
    $dumpfile("fifo.vcd");
    $dumpvars(0, fifo_tb);
end

// Test
initial begin
    clk = 0;
    rst = 1;
    wr_en = 0;
    rd_en = 0;
    data_in = 0;

    #10;
    rst = 0;

    // Write 10
    @(posedge clk);
    wr_en = 1;
    data_in = 8'd10;

    // Write 20
    @(posedge clk);
    data_in = 8'd20;

    // Write 30
    @(posedge clk);
    data_in = 8'd30;

    @(posedge clk);
    wr_en = 0;

    // Read
    @(posedge clk);
    rd_en = 1;

    @(posedge clk);

    @(posedge clk);

    @(posedge clk);
    rd_en = 0;

    #20;

    $finish;
end

endmodule