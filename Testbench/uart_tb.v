`timescale 1ns / 1ps

module uart_tb;

    reg clk = 0;
    reg reset_n = 0;
    reg wr_uart = 0;
    reg [7:0] w_data = 0;

    wire tx;
    wire tx_full;

    integer tests = 0;
    integer errors = 0;
    integer i;

    reg [7:0] received;

    localparam BIT_PERIOD = 1600;

    always #5 clk = ~clk;

    uart uut (
        .clk(clk),
        .reset_n(reset_n),

        .r_data(),
        .rd_uart(1'b0),
        .rx_empty(),
        .rx(1'b1),

        .w_data(w_data),
        .wr_uart(wr_uart),
        .tx_full(tx_full),
        .tx(tx),

        .TIMER_FINAL_VALUE(11'd9)
    );

    task send_byte;
        input [7:0] value;
        begin
            @(negedge clk);
            w_data = value;
            wr_uart = 1;

            @(negedge clk);
            wr_uart = 0;
        end
    endtask

    task receive_check;
        input [7:0] expected;
        begin
            @(negedge tx);

            #(BIT_PERIOD / 2);

            tests = tests + 1;

            if (tx !== 1'b0) begin
                errors = errors + 1;
                $display("Invalid start bit");
            end

            for (i = 0; i < 8; i = i + 1) begin
                #BIT_PERIOD;
                received[i] = tx;
            end

            #BIT_PERIOD;

            if (received === expected &&
                tx === 1'b1)
                $display(
                    "Test %0d: PASS - ASCII = %h (%c)",
                    tests, received, received
                );
            else begin
                errors = errors + 1;
                $display("Test %0d: FAIL", tests);
                $display("Expected: %h Got: %h",
                         expected, received);
            end
        end
    endtask

    initial begin

        repeat (5) @(negedge clk);
        reset_n = 1;

        fork
            begin
                send_byte(8'h41); // A
                send_byte(8'h45); // E
                send_byte(8'h54); // T
                send_byte(8'h20); // Space
                send_byte(8'h53); // S
            end

            begin
                receive_check(8'h41);
                receive_check(8'h45);
                receive_check(8'h54);
                receive_check(8'h20);
                receive_check(8'h53);
            end
        join

        $display("-------------------------");
        $display("Total Tests: %0d", tests);
        $display("Total Errors: %0d", errors);
        $display("-------------------------");

        $finish;

    end

    initial begin
        #200000;
        $display("FAIL: Simulation timeout");
        $finish;
    end

endmodule