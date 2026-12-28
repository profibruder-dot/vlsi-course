`timescale 1ns/1ps
module half_subtractor_tb;
    reg a;
    reg b;
    wire diff;
    reg e_diff;
    wire borrow;
    reg e_borrow;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    half_subtractor dut (.a(a), .b(b), .diff(diff), .borrow(borrow));

    initial begin
        $dumpfile("half_subtractor.vcd");
        $dumpvars(0, half_subtractor_tb);
        for (n = 0; n < 4; n = n + 1) begin
            {a, b} = n;
            #10;
            if (1'b1) begin
                e_diff=a^b; e_borrow=(a<b);
                tests = tests + 1;
                if ({diff, borrow} !== {e_diff, e_borrow}) begin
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
