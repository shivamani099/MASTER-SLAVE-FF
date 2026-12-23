module tb;

reg clk, rst, d;
wire q;

master_dff dut(
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q)
);

// Clock generation
always #5 clk = ~clk;

// Stimulus
initial begin
    clk = 0;
    rst = 1;
    d = 0;

    #10 rst = 0;

    #10 d = 1;
    #10 d = 0;
    #10 d = 1;
    #10 d = 0;

    #20 $finish;
end

// Monitor
initial begin
    $monitor("Time=%0t | clk=%b | rst=%b | d=%b | master=%b | q=%b",
             $time, clk, rst, d, dut.master, q);
end

// Waveform
initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb);
end

endmodule