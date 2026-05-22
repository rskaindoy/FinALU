module banking_alu(
    input  [1:0] sel,          // operation selector
    input  [15:0] balance,      // current balance
    input  [15:0] amount,       // deposit / withdraw amount

    output reg [15:0] result,   // resulting balance
    output reg [1:0] status    // status code; reports operation result
);

    // STATUS CODES
    // 00 = SUCCESS
    // 01 = INSUFFICIENT FUNDS
    // 10 = TRANSACTION CLOSED

    always @(*) begin

        // default values
        result = balance;
        status = 2'b00;

        case(sel)           // acts like a MUX controlled ALU

            // BALANCE INQUIRY
            2'b00: begin
                result = balance;
                status = 2'b00;
            end

            // DEPOSIT
            2'b01: begin
                result = balance + amount;
                status = 2'b00;
            end

            // WITHDRAW
            2'b10: begin

                if(balance >= amount) begin         // sufficient funds
                    result = balance - amount;
                    status = 2'b00;
                end
                else begin                          // insufficient funds
                    result = balance;
                    status = 2'b01;
                end

            end

            // EXIT
            2'b11: begin
                result = balance;
                status = 2'b10;
            end

        endcase

    end

endmodule
