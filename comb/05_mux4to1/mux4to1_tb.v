`timescale 1ns/1ps
module mux4to1_tb;
    reg [3:0] d;
    reg [1:0] sel;
    wire y;
    reg e_y;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    mux4to1 dut (.d(d), .sel(sel), .y(y));

    initial begin
        $dumpfile("mux4to1.vcd");
        $dumpvars(0, mux4to1_tb);
        for (n = 0; n < 64; n = n + 1) begin
            {d, sel} = n;
            #10;
            if (1'b1) begin
                e_y=d[sel];
                tests = tests + 1;
                if ({y} !== {e_y}) begin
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
