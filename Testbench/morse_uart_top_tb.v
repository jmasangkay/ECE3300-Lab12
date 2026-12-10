`timescale 1ns / 1ps

module morse_uart_top_tb;

    reg clk = 0;
    reg reset_n = 0;
    reg b = 0;

    wire tx;

    integer tests = 0;
    integer errors = 0;
    integer i;

    reg [7:0] received;

    localparam BIT_PERIOD = 1600;

    always #5 clk = ~clk;

    morse_uart_top #(
        .TIMER_FINAL_VALUE(9),
        .UART_FINAL_VALUE(11'd9)
    ) uut (
        .clk(clk),
        .reset_n(reset_n),
        .b(b),
        .tx(tx)
    );

    task send_dot;
        begin
            @(negedge clk);
            b = 1;
            repeat (15) @(negedge clk);
            b = 0;
        end
    endtask

    task send_dash;
        begin
            @(negedge clk);
            b = 1;
            repeat (35) @(negedge clk);
            b = 0;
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

                // Letter E
                send_dot;
                repeat (40) @(negedge clk);

                // Letter T
                send_dash;
                repeat (90) @(negedge clk);

                // Letter A
                send_dot;
                repeat (15) @(negedge clk);
                send_dash;
                repeat (90) @(negedge clk);

            end

            begin

                receive_check(8'h45); // E
                receive_check(8'h54); // T
                receive_check(8'h20); // Space
                receive_check(8'h41); // A
                receive_check(8'h20); // Space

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