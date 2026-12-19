module vending_moore_tb;

    reg clk, rst;
    reg item0, item1, item2;
    reg coin5, coin10, cancel;

    wire dispense, change, done;

    vending_machine_moore DUT (
        .clk(clk), .rst(rst),
        .item0(item0), .item1(item1), .item2(item2),
        .coin5(coin5), .coin10(coin10), .cancel(cancel),
        .dispense(dispense), .change(change), .done(done)
    );

    // Clock (10 ns period)
    always #5 clk = ~clk;

    initial begin
        // Initialize
        clk = 0; rst = 1;
        item0 = 0; item1 = 0; item2 = 0;
        coin5 = 0; coin10 = 0; cancel = 0;

        #20 rst = 0;

        // ?? TEST 1: Item0 (?15) ? 10 + 5 ??
        #10 item0 = 1; #10 item0 = 0;
        #10 coin10 = 1; #10 coin10 = 0;
        #10 coin5  = 1; #10 coin5  = 0;
        #30;

        // ?? TEST 2: Item1 (?20) ? 10 + 10 ??
        #10 item1 = 1; #10 item1 = 0;
        #10 coin10 = 1; #10 coin10 = 0;
        #10 coin10 = 1; #10 coin10 = 0;
        #30;

        // ?? TEST 3: Item2 (?25) ? 10 + 10 + 5 ??
        #10 item2 = 1; #10 item2 = 0;
        #10 coin10 = 1; #10 coin10 = 0;
        #10 coin10 = 1; #10 coin10 = 0;
        #10 coin5  = 1; #10 coin5  = 0;
        #30;

        // ?? TEST 4: Cancel after ?5 ??
        #10 item0 = 1; #10 item0 = 0;
        #10 coin5 = 1; #10 coin5 = 0;
        #10 cancel = 1; #10 cancel = 0;
        #30;

        // ?? TEST 5: Overpayment (?15 ? 10 + 10) ??
        #10 item0 = 1; #10 item0 = 0;
        #10 coin10 = 1; #10 coin10 = 0;
        #10 coin10 = 1; #10 coin10 = 0;
        #30;

        // ?? TEST 6: Overpayment (?20 ? 10 + 5 + 10) ??
        #10 item1 = 1; #10 item1 = 0;
        #10 coin10 = 1; #10 coin10 = 0;
        #10 coin5  = 1; #10 coin5  = 0;
        #10 coin10 = 1; #10 coin10 = 0;
        #30;

        // ?? TEST 7: Overpayment (?25 ? 10 + 10 + 10) ??
        #10 item2 = 1; #10 item2 = 0;
        #10 coin10 = 1; #10 coin10 = 0;
        #10 coin10 = 1; #10 coin10 = 0;
        #10 coin10 = 1; #10 coin10 = 0;
        #50;

        $stop;
    end

endmodule