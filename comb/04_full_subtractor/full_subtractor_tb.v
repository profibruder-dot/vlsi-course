`timescale 1ns/1ps
module full_subtractor_tb;
    reg a;
    reg b;
    reg bin;
    wire diff;
    reg e_diff;
    wire bout;
    reg e_bout;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    full_subtractor dut (.a(a), .b(b), .bin(bin), .diff(diff), .bout(bout));

    initial begin
        $dumpfile("full_subtractor.vcd");
        $dumpvars(0, full_subtractor_tb);
        for (n = 0; n < 8; n = n + 1) begin
            {a, b, bin} = n;
            #10;
            if (1'b1) begin
                e_diff=a^b^bin; e_bout=({1'b0,a} < {1'b0,b}+{1'b0,bin});
                tests = tests + 1;
                if ({diff, bout} !== {e_diff, e_bout}) begin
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
