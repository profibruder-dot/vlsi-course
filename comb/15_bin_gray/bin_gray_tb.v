`timescale 1ns/1ps
module bin_gray_tb;
    reg [3:0] bin;
    wire [3:0] gray;
    reg [3:0] e_gray;
    wire [3:0] back;
    reg [3:0] e_back;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    bin_gray dut (.bin(bin), .gray(gray), .back(back));

    initial begin
        $dumpfile("bin_gray.vcd");
        $dumpvars(0, bin_gray_tb);
        for (n = 0; n < 16; n = n + 1) begin
            {bin} = n;
            #10;
            if (1'b1) begin
                e_gray=bin^(bin>>1); e_back=bin;
                tests = tests + 1;
                if ({gray, back} !== {e_gray, e_back}) begin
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
