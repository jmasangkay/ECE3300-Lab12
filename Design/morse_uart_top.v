`timescale 1ns / 1ps

module morse_uart_top #(
    parameter TIMER_FINAL_VALUE = 14_999_999,
    parameter UART_FINAL_VALUE = 11'd650
)(
    input clk,
    input reset_n,
    input b,
    output tx
);

    wire dot, dash, lg, wg;
    wire shift, clear_symbol;
    wire [4:0] symbol;
    wire [2:0] symbol_count;
    wire [7:0] rom_addr;
    wire [7:0] rom_data;
    wire tx_full;

    reg wg_delayed;
    reg write_pending;

    assign shift = dot | dash;
    assign clear_symbol = lg | wg;

    // Morse decoder
    morse_decoder_2 #(
        .TIMER_FINAL_VALUE(TIMER_FINAL_VALUE)
    ) DECODER (
        .clk(clk),
        .reset_n(reset_n),
        .b(b),
        .dot(dot),
        .dash(dash),
        .lg(lg),
        .wg(wg)
    );

    // Shift register
    shift_register_5bit SHIFT_REG (
        .clk(clk),
        .reset_n(reset_n & ~clear_symbol),
        .shift(shift),
        .SI(dash),
        .symbol(symbol)
    );

    // Symbol counter
    udl_counter #(
        .BITS(3)
    ) COUNTER (
        .clk(clk),
        .reset_n(reset_n),
        .enable(shift | clear_symbol),
        .up(1'b1),
        .load(clear_symbol |
              (symbol_count == 3'd5)),
        .D(3'b000),
        .Q(symbol_count)
    );

    // Select letter or space
    assign rom_addr = wg_delayed ?
                      8'b110_00000 :
                      {symbol_count, symbol};

    synch_rom ROM (
        .clk(clk),
        .addr(rom_addr),
        .data(rom_data)
    );

    // ROM timing logic
    always @(posedge clk) begin
        if (!reset_n) begin
            wg_delayed <= 0;
            write_pending <= 0;
        end
        else begin
            wg_delayed <= wg;

            write_pending <=
                ((lg | wg) &&
                (symbol_count != 0)) |
                wg_delayed;
        end
    end

    // UART communication
    uart UART (
        .clk(clk),
        .reset_n(reset_n),

        .r_data(),
        .rd_uart(1'b0),
        .rx_empty(),
        .rx(1'b1),

        .w_data(rom_data),
        .wr_uart(write_pending & ~tx_full),
        .tx_full(tx_full),
        .tx(tx),

        .TIMER_FINAL_VALUE(UART_FINAL_VALUE)
    );

endmodule