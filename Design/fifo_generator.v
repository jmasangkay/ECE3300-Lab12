`timescale 1ns / 1ps

module fifo_generator_0(
    input clk,
    input srst,
    input [7:0] din,
    input wr_en,
    input rd_en,
    output [7:0] dout,
    output full,
    output empty
);

    reg [7:0] mem [0:15];

    reg [3:0] wr_ptr;
    reg [3:0] rd_ptr;
    reg [4:0] count;

    wire write_en;
    wire read_en;

    assign empty = (count == 0);
    assign full = (count == 16);

    assign write_en = wr_en && !full;
    assign read_en = rd_en && !empty;

    assign dout = empty ? 8'h00 : mem[rd_ptr];

    always @(posedge clk) begin
        if (srst) begin
            wr_ptr <= 0;
            rd_ptr <= 0;
            count <= 0;
        end
        else begin

            if (write_en) begin
                mem[wr_ptr] <= din;
                wr_ptr <= wr_ptr + 1'b1;
            end

            if (read_en) begin
                rd_ptr <= rd_ptr + 1'b1;
            end

            case ({write_en, read_en})
                2'b10: count <= count + 1'b1;
                2'b01: count <= count - 1'b1;
                default: count <= count;
            endcase

        end
    end

endmodule