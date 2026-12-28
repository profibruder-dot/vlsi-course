`timescale 1ns/1ps
module alu4_tb;
    reg [3:0] a;
    reg [3:0] b;
    reg [2:0] op;
    wire [3:0] y;
    reg [3:0] e_y;
    wire carry;
    reg e_carry;
    wire zero;
    reg e_zero;
    integer n, k, errors = 0, tests = 0;
    reg [7:0] t;

    alu4 dut (.a(a), .b(b), .op(op), .y(y), .carry(carry), .zero(zero));

    initial begin
        $dumpfile("alu4.vcd");
        $dumpvars(0, alu4_tb);
        for (n = 0; n < 2048; n = n + 1) begin
            {a, b, op} = n;
            #10;
            if (1'b1) begin
                e_carry=0; case(op) 0:{e_carry,e_y}=a+b; 1:begin e_y=a-b; e_carry=(a<b); end 2:e_y=a&b; 3:e_y=a|b; 4:e_y=a^b; 5:e_y=~a; 6:e_y=a<<1; default:e_y=a>>1; endcase e_zero=(e_y==0);
                tests = tests + 1;
                if ({y, carry, zero} !== {e_y, e_carry, e_zero}) begin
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
