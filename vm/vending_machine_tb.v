`timescale 1ns/1ps

module vending_machine_tb;

    reg clk;
    reg reset;
    reg coin5;
    reg coin10;

    wire dispense;
    wire change5;

    vending_machine uut (
        .clk(clk),
        .reset(reset),
        .coin5(coin5),
        .coin10(coin10),
        .dispense(dispense),
        .change5(change5)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        // Initialize
        clk   = 0;
        reset = 1;
        coin5 = 0;
        coin10 = 0;

        #10;
        reset = 0;

        // Test 1: ₹5 + ₹10 = ₹15
        $display("Test 1: Insert ₹5");
        coin5 = 1;
        #10;
        coin5 = 0;

        $display("Test 1: Insert ₹10");
        coin10 = 1;
        #10;
        coin10 = 0;

        // Test 2: ₹10 + ₹5 = ₹15
        #10;
        $display("Test 2: Insert ₹10");
        coin10 = 1;
        #10;
        coin10 = 0;

        $display("Test 2: Insert ₹5");
        coin5 = 1;
        #10;
        coin5 = 0;

        // Test 3: ₹10 + ₹10 = ₹20
        #10;
        $display("Test 3: Insert ₹10");
        coin10 = 1;
        #10;
        coin10 = 0;

        $display("Test 3: Insert another ₹10");
        coin10 = 1;
        #10;
        coin10 = 0;

        #20;

        $finish;
    end

    // Monitor
    initial begin
        $monitor(
            "Time=%0t | Reset=%b | Coin5=%b | Coin10=%b | Dispense=%b | Change5=%b",
            $time, reset, coin5, coin10, dispense, change5
        );
    end

endmodule