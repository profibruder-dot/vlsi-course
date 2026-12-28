`timescale 1ns/1ps
module parity_tb;
    reg [7:0] d;
    wire even_bit;
    reg e_even_bit;
    wire odd_bit;
    reg e_odd_bit;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    parity dut (.d(d), .even_bit(even_bit), .odd_bit(odd_bit));

    initial begin
        $dumpfile("parity.vcd");
        $dumpvars(0, parity_tb);
        for (n = 0; n < 256; n = n + 1) begin
            {d} = n;
            #10;
            if (1'b1) begin
                e_even_bit=0; for(k=0;k<8;k=k+1) e_even_bit=e_even_bit^d[k]; e_odd_bit=~e_even_bit;
                tests = tests + 1;
                if ({even_bit, odd_bit} !== {e_even_bit, e_odd_bit}) begin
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
