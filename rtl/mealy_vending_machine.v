module vending_machine_mealy (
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
    output reg done);

    parameter IDLE   = 4'd0,
              I0_S0  = 4'd1,
              I0_S5  = 4'd2,
              I0_S10 = 4'd3,
              I1_S0  = 4'd4,
              I1_S5  = 4'd5,
              I1_S10 = 4'd6,
              I1_S15 = 4'd7,
              I2_S0  = 4'd8,
              I2_S5  = 4'd9,
              I2_S10 = 4'd10,
              I2_S15 = 4'd11,
              I2_S20 = 4'd12;

    reg [3:0] state, next_state;

    always @(posedge clk or posedge rst) begin
        if (rst) state <= IDLE;
        else     state <= next_state;
    end

    always @(*) begin
        next_state = state;
        dispense = 0;
        change   = 0;
        done     = 0;

        if (cancel) begin
            change = 1;
            done   = 1;
            next_state = IDLE;
        end
        else begin
            case (state)

                IDLE:
                    if      (item0) next_state = I0_S0;
                    else if (item1) next_state = I1_S0;
                    else if (item2) next_state = I2_S0;

                // -------- ITEM0 --------
                I0_S0:
                    if      (coin5)  next_state = I0_S5;
                    else if (coin10) next_state = I0_S10;

                I0_S5:
                    if      (coin5)  next_state = I0_S10;
                    else if (coin10) begin
                        dispense = 1; done = 1;
                        next_state = IDLE;
                    end

                I0_S10:
                    if      (coin5) begin
                        dispense = 1; done = 1;
                        next_state = IDLE;
                    end
                    else if (coin10) begin
                        dispense = 1; change = 1; done = 1;
                        next_state = IDLE;
                    end

                // -------- ITEM1 --------
                I1_S0:
                    if      (coin5)  next_state = I1_S5;
                    else if (coin10) next_state = I1_S10;

                I1_S5:
                    if      (coin5)  next_state = I1_S10;
                    else if (coin10) next_state = I1_S15;

                I1_S10:
                    if      (coin5)  next_state = I1_S15;
                    else if (coin10) begin
                        dispense = 1; done = 1;
                        next_state = IDLE;
                    end

                I1_S15:
                    if      (coin5) begin
                        dispense = 1; done = 1;
                        next_state = IDLE;
                    end
                    else if (coin10) begin
                        dispense = 1; change = 1; done = 1;
                        next_state = IDLE;
                    end

                // -------- ITEM2 --------
                I2_S0:
                    if      (coin5)  next_state = I2_S5;
                    else if (coin10) next_state = I2_S10;

                I2_S5:
                    if      (coin5)  next_state = I2_S10;
                    else if (coin10) next_state = I2_S15;

                I2_S10:
                    if      (coin5)  next_state = I2_S15;
                    else if (coin10) next_state = I2_S20;

                I2_S15:
                    if      (coin5)  next_state = I2_S20;
                    else if (coin10) begin
                        dispense = 1; done = 1;
                        next_state = IDLE;
                    end

                I2_S20:
                    if      (coin5) begin
                        dispense = 1; done = 1;
                        next_state = IDLE;
                    end
                    else if (coin10) begin
                        dispense = 1; change = 1; done = 1;
                        next_state = IDLE;
                    end

                default: next_state = IDLE;
            endcase
        end
    end
endmodule