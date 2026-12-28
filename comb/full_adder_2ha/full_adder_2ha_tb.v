`timescale 1ns/1ps
module full_adder_2ha_tb;
    reg a;
    reg b;
    reg cin;
    wire sum;
    reg e_sum;
    wire cout;
    reg e_cout;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    full_adder_2ha dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $dumpfile("full_adder_2ha.vcd");
        $dumpvars(0, full_adder_2ha_tb);
        for (n = 0; n < 8; n = n + 1) begin
            {a, b, cin} = n;
            #10;
            if (1'b1) begin
                {e_cout,e_sum}=a+b+cin;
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
