`timescale 1ns/1ps
module demux1to4_tb;
    reg d;
    reg [1:0] sel;
    wire [3:0] y;
    reg [3:0] e_y;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    demux1to4 dut (.d(d), .sel(sel), .y(y));

    initial begin
        $dumpfile("demux1to4.vcd");
        $dumpvars(0, demux1to4_tb);
        for (n = 0; n < 8; n = n + 1) begin
            {d, sel} = n;
            #10;
            if (1'b1) begin
                e_y=4'b0; e_y[sel]=d;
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
