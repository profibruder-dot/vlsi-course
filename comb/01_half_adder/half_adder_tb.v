`timescale 1ns/1ps
module half_adder_tb;
    reg a;
    reg b;
    wire sum;
    reg e_sum;
    wire carry;
    reg e_carry;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    half_adder dut (.a(a), .b(b), .sum(sum), .carry(carry));

    initial begin
        $dumpfile("half_adder.vcd");
        $dumpvars(0, half_adder_tb);
        for (n = 0; n < 4; n = n + 1) begin
            {a, b} = n;
            #10;
            if (1'b1) begin
                {e_carry,e_sum}=a+b;
                tests = tests + 1;
                if ({sum, carry} !== {e_sum, e_carry}) begin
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
