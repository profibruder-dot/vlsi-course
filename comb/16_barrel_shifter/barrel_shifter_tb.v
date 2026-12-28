`timescale 1ns/1ps
module barrel_shifter_tb;
    reg [7:0] d;
    reg [2:0] amt;
    wire [7:0] y;
    reg [7:0] e_y;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    barrel_shifter dut (.d(d), .amt(amt), .y(y));

    initial begin
        $dumpfile("barrel_shifter.vcd");
        $dumpvars(0, barrel_shifter_tb);
        for (n = 0; n < 2048; n = n + 1) begin
            {d, amt} = n;
            #10;
            if (1'b1) begin
                e_y=d<<amt;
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
