`timescale 1ns/1ps

module tb_pulse_generator;

    reg clk;
    reg rst;
    wire out1, out2, out3;

    // Set 1: HIGH 3, LOW 7
    pulse_generator #(.PULSE_DURATION(3), .PULSE_PERIOD(10))
        p1 (.clk(clk), .rst(rst), .pulse_out(out1));

    // Set 2: HIGH 5, LOW 3
    pulse_generator #(.PULSE_DURATION(5), .PULSE_PERIOD(8))
        p2 (.clk(clk), .rst(rst), .pulse_out(out2));

    // Set 3: HIGH 1, LOW 3
    pulse_generator #(.PULSE_DURATION(1), .PULSE_PERIOD(4))
        p3 (.clk(clk), .rst(rst), .pulse_out(out3));

    // clock with 10 ns period
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        #22 rst = 0;
        #400 $finish;
    end

endmodule
