`timescale 1ns / 1ps

module lab12_board(
    input clk,
    input btnC,
    input btnD,
    output tx
);

    wire reset_n;
    wire morse_button;

    assign reset_n = ~btnD;

    // Button debouncer
    button B0 (
        .clk(clk),
        .reset_n(reset_n),
        .noisy(btnC),
        .debounced(morse_button),
        .p_edge(),
        .n_edge(),
        ._edge()
    );

    // Morse-to-UART system
    morse_uart_top #(
        .TIMER_FINAL_VALUE(14_999_999),
        .UART_FINAL_VALUE(11'd650)
    ) CORE (
        .clk(clk),
        .reset_n(reset_n),
        .b(morse_button),
        .tx(tx)
    );

endmodule