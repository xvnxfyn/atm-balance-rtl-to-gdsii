`timescale 1ns/1ps
module tb_atm_balance;
    reg clk, rst, commit, deposit;
    reg [7:0] amount;
    wire [7:0] balance;
    wire accept;
    integer refbal, checks, errors, b, d, a;
    atm_balance dut(.clk(clk), .rst(rst), .commit(commit),
        .deposit(deposit), .amount(amount), .balance(balance), .accept(accept));
    always #10 clk = ~clk;
    task step;
        input r, c, dep;
        input [7:0] n;
        integer candidate;
        reg ok;
        begin
            @(negedge clk);
            rst=r; commit=c; deposit=dep; amount=n;
            candidate=refbal;
            if (dep) candidate=candidate+n;
            else candidate=candidate-n;
            ok=!r && c && n!=0 && candidate>=0 && candidate<=255;
            #5;
            if (accept !== ok) begin
                errors=errors+1;
                if (errors<10) $display("FAIL accept at %0d expected=%b got=%b",checks,ok,accept);
            end
            @(posedge clk); #1;
            if (r) refbal=100;
            else if (ok) refbal=candidate;
            if (balance !== refbal[7:0]) begin
                errors=errors+1;
                if (errors<10) $display("FAIL balance at %0d expected=%d got=%d",checks,refbal,balance);
            end
            checks=checks+1;
            if (checks<=12) $display("step=%0d rst=%b commit=%b deposit=%b amount=%0d accept_pre=%b(expected) balance=%0d",checks,r,c,dep,n,ok,balance);
        end
    endtask
    initial begin
        clk=0; rst=1; commit=0; deposit=0; amount=0;
        checks=0; errors=0; refbal=100;
        $display("Kevin Maulana Sofyan | 101032400170 | Kelompok J");
`ifdef __ICARUS__
        $dumpfile("balance.vcd"); $dumpvars(0,dut);
`endif
        step(1,1,1,80); step(0,0,1,10); step(0,1,0,30);
        step(0,1,0,71); step(0,1,0,70); step(0,1,0,1);
        step(0,1,1,255); step(0,1,1,1); step(0,1,1,0);
        step(0,1,0,0); step(0,1,0,255); step(1,1,0,1);
`ifdef __ICARUS__
        $dumpoff;
`endif
        for(b=0;b<256;b=b+1)
          for(d=0;d<2;d=d+1)
            for(a=0;a<256;a=a+1) begin
                step(1,0,0,0);
                if (b>=100) step(0,1,1,b-100);
                else step(0,1,0,100-b);
                step(0,1,d[0],a[7:0]);
            end
        if (errors==0 && checks==393228)
            $display("PASS atm_balance | 12 directed + 131072 combinations | %0d cycles",checks);
        else $display("FAIL errors=%0d cycles=%0d",errors,checks);
        $finish;
    end
endmodule
