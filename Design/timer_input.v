`timescale 1ns / 1ps

module timer_input #(
    parameter BITS = 11
)(
    input clk,
    input reset_n,
    input enable,
    input [BITS-1:0] FINAL_VALUE,
    output done
);

    reg [BITS-1:0] count;

    assign done = (count == FINAL_VALUE);

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            count <= 0;
        else if (enable) begin
            if (done)
                count <= 0;
            else
                count <= count + 1'b1;
        end
    end

endmodule