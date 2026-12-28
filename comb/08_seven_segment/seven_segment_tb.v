`timescale 1ns/1ps
module seven_segment_tb;
    reg [3:0] bcd;
    wire [6:0] seg;
    reg [6:0] e_seg;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    seven_segment dut (.bcd(bcd), .seg(seg));

    initial begin
        $dumpfile("seven_segment.vcd");
        $dumpvars(0, seven_segment_tb);
        for (n = 0; n < 16; n = n + 1) begin
            {bcd} = n;
            #10;
            if (1'b1) begin
                case(bcd) 0: e_seg=7'b0111111; 1: e_seg=7'b0000110; 2: e_seg=7'b1011011; 3: e_seg=7'b1001111; 4: e_seg=7'b1100110; 5: e_seg=7'b1101101; 6: e_seg=7'b1111101; 7: e_seg=7'b0000111; 8: e_seg=7'b1111111; 9: e_seg=7'b1101111; default: e_seg=7'b0; endcase
                tests = tests + 1;
                if ({seg} !== {e_seg}) begin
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
