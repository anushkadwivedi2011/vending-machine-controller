module vending_machine_moore(
    input  clk,
    input  rst,
    input  item0,
    input  item1,
    input  item2,
    input  coin5,
    input  coin10,
    input  cancel,
    output reg dispense,
    output reg change,
    output reg done
);

    // 16 states, 4-bit encoding
    parameter IDLE            = 4'd0,
              I0_S0           = 4'd1,   // Item0 (Rs15) accumulation
              I0_S5           = 4'd2,
              I0_S10          = 4'd3,
              I1_S0           = 4'd4,   // Item1 (Rs20) accumulation
              I1_S5           = 4'd5,
              I1_S10          = 4'd6,
              I1_S15          = 4'd7,
              I2_S0           = 4'd8,   // Item2 (Rs25) accumulation
              I2_S5           = 4'd9,
              I2_S10          = 4'd10,
              I2_S15          = 4'd11,
              I2_S20          = 4'd12,
              DISPENSE        = 4'd13,  // Exact payment  - dispense=1, done=1
              DISPENSE_CHANGE = 4'd14,  // Overpayment   - dispense=1, change=1, done=1
              CANCEL_S        = 4'd15;  // Cancel/abort  - change=1, done=1

    reg [3:0] state, next_state;

    always @(posedge clk or posedge rst) begin
        if (rst) state <= IDLE;
        else     state <= next_state;
    end

    always @(*) begin
        next_state = state; // default: hold
        case (state)

            IDLE:
                if      (item0) next_state = I0_S0;
                else if (item1) next_state = I1_S0;
                else if (item2) next_state = I2_S0;

            // Item0 (Rs15)
            I0_S0:
                if      (cancel) next_state = CANCEL_S;
                else if (coin5)  next_state = I0_S5;
                else if (coin10) next_state = I0_S10;

            I0_S5:
                if      (cancel) next_state = CANCEL_S;
                else if (coin5)  next_state = I0_S10;
                else if (coin10) next_state = DISPENSE;         // Rs5+Rs10 = Rs15 exact

            I0_S10:
                if      (cancel) next_state = CANCEL_S;
                else if (coin5)  next_state = DISPENSE;         // Rs10+Rs5 = Rs15 exact
                else if (coin10) next_state = DISPENSE_CHANGE;  // Rs10+Rs10 = Rs20 ? change Rs5

            // Item1 (Rs20) 
            I1_S0:
                if      (cancel) next_state = CANCEL_S;
                else if (coin5)  next_state = I1_S5;
                else if (coin10) next_state = I1_S10;

            I1_S5:
                if      (cancel) next_state = CANCEL_S;
                else if (coin5)  next_state = I1_S10;
                else if (coin10) next_state = I1_S15;

            I1_S10:
                if      (cancel) next_state = CANCEL_S;
                else if (coin5)  next_state = I1_S15;
                else if (coin10) next_state = DISPENSE;         // Rs10+Rs10 = Rs20 exact

            I1_S15:
                if      (cancel) next_state = CANCEL_S;
                else if (coin5)  next_state = DISPENSE;         // Rs15+Rs5 = Rs20 exact
                else if (coin10) next_state = DISPENSE_CHANGE;  // Rs15+Rs10 = Rs25 ? change Rs5

            // Item2 (Rs25)
            I2_S0:
                if      (cancel) next_state = CANCEL_S;
                else if (coin5)  next_state = I2_S5;
                else if (coin10) next_state = I2_S10;

            I2_S5:
                if      (cancel) next_state = CANCEL_S;
                else if (coin5)  next_state = I2_S10;
                else if (coin10) next_state = I2_S15;

            I2_S10:
                if      (cancel) next_state = CANCEL_S;
                else if (coin5)  next_state = I2_S15;
                else if (coin10) next_state = I2_S20;

            I2_S15:
                if      (cancel) next_state = CANCEL_S;
                else if (coin5)  next_state = I2_S20;
                else if (coin10) next_state = DISPENSE;         // Rs15+Rs10 = Rs25 exact

            I2_S20:
                if      (cancel) next_state = CANCEL_S;
                else if (coin5)  next_state = DISPENSE;         // Rs20+Rs5 = Rs25 exact
                else if (coin10) next_state = DISPENSE_CHANGE;  // Rs20+Rs10 = Rs30 ? change Rs5

            // Output states (single-cycle pulses)
            DISPENSE:        next_state = IDLE;
            DISPENSE_CHANGE: next_state = IDLE;
            CANCEL_S:        next_state = IDLE;

            default: next_state = IDLE;
        endcase
    end

    // Moore output logic (depends only on current state)
    always @(*) begin
        dispense = 1'b0;
        change   = 1'b0;
        done     = 1'b0;
        case (state)
            DISPENSE:        begin dispense = 1'b1;                 done = 1'b1; end
            DISPENSE_CHANGE: begin dispense = 1'b1; change = 1'b1;  done = 1'b1; end
            CANCEL_S:        begin                  change = 1'b1;  done = 1'b1; end
        endcase
    end
endmodule