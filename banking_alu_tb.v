// checks all four operations

`timescale 1ns/1ps

module banking_alu_tb;

    reg  [1:0] sel;
    reg  [15:0] balance;
    reg  [15:0] amount;

    wire [15:0] result;
    wire [1:0] status;

    // instantiate ALU module
    banking_alu uut (
        .sel(sel),
        .balance(balance),
        .amount(amount),
        .result(result),
        .status(status)
    );

    initial begin

        $display("---- FINALU TEST ----");

        // initial values
        balance = 16'd100;


        // BALANCE INQUIRY
        sel = 2'b00;
        amount = 16'd0;

        #10;
        $display("BALANCE INQUIRY");
        $display("Balance = %d", result);
        $display("Status  = %b\n", status);


        // DEPOSIT
        sel = 2'b01;
        amount = 16'd50;     // add 50

        #10;
        $display("DEPOSIT");
        $display("New Balance = %d", result);
        $display("Status      = %b\n", status);


        // WITHDRAW SUCCESS
        sel = 2'b10;
        amount = 16'd30;     // subtract 30

        #10;
        $display("WITHDRAW SUCCESS");
        $display("New Balance = %d", result);
        $display("Status      = %b\n", status);


        // WITHDRAW FAIL
        sel = 2'b10;
        amount = 16'd200;    // withdraw 200

        #10;
        $display("WITHDRAW FAIL");
        $display("Balance = %d", result);
        $display("Status  = %b\n", status);


        // EXIT
        sel = 2'b11;
        amount = 16'd0;

        #10;
        $display("EXIT");
        $display("Status = %b\n", status);

        $finish;

    end

endmodule