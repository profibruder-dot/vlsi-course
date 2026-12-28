`timescale 1ns/1ps
module decoder3to8_tb;
    reg [2:0] a;
    reg en;
    wire [7:0] y;
    reg [7:0] e_y;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    decoder3to8 dut (.a(a), .en(en), .y(y));

    initial begin
        $dumpfile("decoder3to8.vcd");
        $dumpvars(0, decoder3to8_tb);
        for (n = 0; n < 16; n = n + 1) begin
            {a, en} = n;
            #10;
            if (1'b1) begin
                e_y=8'b0; e_y[a]=en;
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
