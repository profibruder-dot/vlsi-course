`timescale 1ns/1ps
module encoder8to3_tb;
    reg [7:0] d;
    wire [2:0] y;
    reg [2:0] e_y;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    encoder8to3 dut (.d(d), .y(y));

    initial begin
        $dumpfile("encoder8to3.vcd");
        $dumpvars(0, encoder8to3_tb);
        for (n = 0; n < 256; n = n + 1) begin
            {d} = n;
            #10;
            if (d != 0 && (d & (d - 8'd1)) == 0) begin
                e_y=0; for(k=0;k<8;k=k+1) if(d[k]) e_y=k;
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
