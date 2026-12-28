`timescale 1ns/1ps
module basic_gates_tb;
    reg a;
    reg b;
    wire y_not;
    reg e_y_not;
    wire y_and;
    reg e_y_and;
    wire y_or;
    reg e_y_or;
    wire y_nand;
    reg e_y_nand;
    wire y_nor;
    reg e_y_nor;
    wire y_xor;
    reg e_y_xor;
    wire y_xnor;
    reg e_y_xnor;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    basic_gates dut (.a(a), .b(b), .y_not(y_not), .y_and(y_and), .y_or(y_or), .y_nand(y_nand), .y_nor(y_nor), .y_xor(y_xor), .y_xnor(y_xnor));

    initial begin
        $dumpfile("basic_gates.vcd");
        $dumpvars(0, basic_gates_tb);
        for (n = 0; n < 4; n = n + 1) begin
            {a, b} = n;
            #10;
            if (1'b1) begin
                e_y_not=~a; e_y_and=a&b; e_y_or=a|b; e_y_nand=~(a&b); e_y_nor=~(a|b); e_y_xor=a^b; e_y_xnor=~(a^b);
                tests = tests + 1;
                if ({y_not, y_and, y_or, y_nand, y_nor, y_xor, y_xnor} !== {e_y_not, e_y_and, e_y_or, e_y_nand, e_y_nor, e_y_xor, e_y_xnor}) begin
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
