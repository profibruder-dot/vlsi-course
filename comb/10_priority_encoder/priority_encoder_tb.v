`timescale 1ns/1ps
module priority_encoder_tb;
    reg [7:0] d;
    wire [2:0] y;
    reg [2:0] e_y;
    wire valid;
    reg e_valid;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    priority_encoder dut (.d(d), .y(y), .valid(valid));

    initial begin
        $dumpfile("priority_encoder.vcd");
        $dumpvars(0, priority_encoder_tb);
        for (n = 0; n < 256; n = n + 1) begin
            {d} = n;
            #10;
            if (1'b1) begin
                e_y=0; for(k=0;k<8;k=k+1) if(d[k]) e_y=k; e_valid=(d!=0);
                tests = tests + 1;
                if ({y, valid} !== {e_y, e_valid}) begin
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
