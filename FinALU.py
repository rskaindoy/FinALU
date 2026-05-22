# Python UI -> Verilog ALU -> Python Output

import random
import subprocess

# initial random balance
balance = random.randint(100, 500)

# status messages
SUCCESS = "SUCCESS"
INSUFFICIENT = "INSUFFICIENT FUNDS"
CLOSED = "TRANSACTION CLOSED"

running = True

print("- - - - - - - -  - - - - - -  - - -")
print("              FinALU")
print("   MINI BANKING ALU SIMULATOR")
print("- - - - - - - -  - - - - - -  - - -")

while running:
    # MENU
    print("\nSelect Operation:")
    print("00 - Balance Inquiry")
    print("01 - Deposit")
    print("10 - Withdraw")
    print("11 - Exit")

    sel = input("\nEnter operation code: ")
    # balance = input("Enter current balance: ")

    # amount only needed for deposit/withdraw
    if sel == "01" or sel == "10":
        amount = input("Enter amount: ")
    else:
        amount = "0"
    
    # automatically creates temporary testbench
    tb_code = f"""
`timescale 1ns/1ps

module banking_alu_tb;

    reg [1:0] sel;
    reg [15:0] balance;
    reg [15:0] amount;

    wire [15:0] result;
    wire [1:0] status;

    banking_alu uut (
        .sel(sel),
        .balance(balance),
        .amount(amount),
        .result(result),
        .status(status)
    );

    initial begin

        sel = 2'b{sel};
        balance = 16'd{balance};
        amount = 16'd{amount};

        #10;

        $display("RESULT    = %d", result);
        $display("STATUS    = %b", status);

        $finish;

    end

endmodule
"""
    
    # write temporary testbench file
    with open("temp_tb.v", "w") as f:
        f.write(tb_code)

    # compile verilog
    subprocess.run(["iverilog", "-o", "sim", "banking_alu.v", "temp_tb.v"])

    # run simulation
    result = subprocess.run(["vvp", "sim"], capture_output=True, text=True)

    # print outputs
    print("\n----- VERILOG OUTPUT -----")
    print(result.stdout)
    result = result.stdout.split("RESULT    =")[1].split()[0]
    balance = int(result)

    if sel == "11":
        running = False