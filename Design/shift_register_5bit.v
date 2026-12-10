`timescale 1ns / 1ps

module shift_register_5bit(
    input clk,
    input reset_n,
    input shift,
    input SI,
    output reg [4:0] symbol
);

    always @(posedge clk) begin
        if (!reset_n)
            symbol <= 5'b00000;
        else if (shift)
            symbol <= {symbol[3:0], SI};
    end

endmodule