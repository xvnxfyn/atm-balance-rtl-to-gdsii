// Kevin Maulana Sofyan | Kelompok J
// commit is high for exactly one CHECK cycle per transaction.
module atm_balance(
    input wire clk, rst, commit, deposit,
    input wire [7:0] amount,
    output reg [7:0] balance,
    output wire accept
);
    wire [8:0] sum;
    assign sum = {1'b0, balance} + {1'b0, amount};
    assign accept = commit && !rst && (amount != 8'd0) &&
                    (deposit ? !sum[8] : (amount <= balance));
    always @(posedge clk) begin
        if (rst)
            balance <= 8'd100;
        else if (accept)
            balance <= deposit ? sum[7:0] : balance - amount;
    end
endmodule
