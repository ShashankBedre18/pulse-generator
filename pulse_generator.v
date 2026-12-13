`timescale 1ns/1ps

module pulse_generator #(
    parameter PULSE_DURATION = 3,    // cycles the output is HIGH
    parameter PULSE_PERIOD   = 10    // total cycles (HIGH + LOW), maximum 256
)(
    input      clk,
    input      rst,
    output reg pulse_out
);

    reg [7:0] count;

    always @(posedge clk) begin
        if (rst) begin
            count     <= 0;
            pulse_out <= 0;
        end
        else begin
            // HIGH for the first PULSE_DURATION counts, then LOW
            if (count < PULSE_DURATION)
                pulse_out <= 1;
            else
                pulse_out <= 0;

            // count 0, 1, 2 ... PULSE_PERIOD-1, then start again
            if (count == PULSE_PERIOD - 1)
                count <= 0;
            else
                count <= count + 1;
        end
    end

endmodule
