module vending_mealy_tb;
    reg clk, rst;
    reg item0, item1, item2;
    reg coin5, coin10, cancel;
    wire dispense, change, done;

    vending_machine_mealy DUT (
        .clk(clk), .rst(rst),
        .item0(item0), .item1(item1), .item2(item2),
        .coin5(coin5), .coin10(coin10),
        .cancel(cancel),
        .dispense(dispense), .change(change), .done(done));

    always #10 clk = ~clk;

    initial begin
        // Initialize
        clk = 0; rst = 1;
        item0 = 0; item1 = 0; item2 = 0;
        coin5 = 0; coin10 = 0; cancel = 0;

        #20 rst = 0;

        // -------- TEST 1: Item0 (?15) ? 10 + 5 --------
        #20 item0 = 1; #20 item0 = 0;
        #20 coin10 = 1; #20 coin10 = 0;
        #20 coin5  = 1; #20 coin5  = 0;
        #60;

        // -------- TEST 2: Item1 (?20) ? 10 + 10 --------
        #20 item1 = 1; #20 item1 = 0;
        #20 coin10 = 1; #20 coin10 = 0;
        #20 coin10 = 1; #20 coin10 = 0;
        #60;

        // -------- TEST 3: Item2 (?25) ? 10 + 10 + 5 --------
        #20 item2 = 1; #20 item2 = 0;
        #20 coin10 = 1; #20 coin10 = 0;
        #20 coin10 = 1; #20 coin10 = 0;
        #20 coin5  = 1; #20 coin5  = 0;
        #60;

        // -------- TEST 4: Overpayment --------
        #20 item2 = 1; #20 item2 = 0;
        #20 coin10 = 1; #20 coin10 = 0;
        #20 coin10 = 1; #20 coin10 = 0;
        #20 coin10 = 1; #20 coin10 = 0; // change expected
        #60;

        // -------- TEST 5: Cancel --------
        #20 item1 = 1; #20 item1 = 0;
        #20 coin5 = 1; #20 coin5 = 0;
        #20 cancel = 1; #20 cancel = 0;
        #60;

        $stop;
    end

endmodule