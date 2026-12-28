`timescale 1ns/1ps
module comparator4_tb;
    reg [3:0] a;
    reg [3:0] b;
    wire gt;
    reg e_gt;
    wire eq;
    reg e_eq;
    wire lt;
    reg e_lt;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    comparator4 dut (.a(a), .b(b), .gt(gt), .eq(eq), .lt(lt));

    initial begin
        $dumpfile("comparator4.vcd");
        $dumpvars(0, comparator4_tb);
        for (n = 0; n < 256; n = n + 1) begin
            {a, b} = n;
            #10;
            if (1'b1) begin
                e_gt=(a>b); e_eq=(a==b); e_lt=(a<b);
                tests = tests + 1;
                if ({gt, eq, lt} !== {e_gt, e_eq, e_lt}) begin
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
