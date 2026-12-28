`timescale 1ns/1ps
module bcd_adder_tb;
    reg [3:0] a;
    reg [3:0] b;
    reg cin;
    wire [3:0] sum;
    reg [3:0] e_sum;
    wire cout;
    reg e_cout;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    bcd_adder dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $dumpfile("bcd_adder.vcd");
        $dumpvars(0, bcd_adder_tb);
        for (n = 0; n < 512; n = n + 1) begin
            {a, b, cin} = n;
            #10;
            if (a <= 9 && b <= 9) begin
                t=a+b+cin; e_cout=(t>9); e_sum=(t>9)?t-10:t;
                tests = tests + 1;
                if ({sum, cout} !== {e_sum, e_cout}) begin
                    errors = errors + 1;
                    $display("wrong at input %0d", n);
                end
            end
        end
        if (errors == 0) $display("PASS: %0d tests", tests);
        else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
