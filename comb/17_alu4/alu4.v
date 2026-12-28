module alu4 (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire [2:0] op,
    output wire [3:0] y,
    output wire carry,
    output wire zero
);
    // op: 0 add, 1 sub, 2 and, 3 or, 4 xor, 5 not, 6 shl, 7 shr
    // carry is the carry of add, or the borrow of sub
    reg [4:0] r;
    always @(*) begin
        case (op)
            3'd0: r = a + b;
            3'd1: r = a - b;
            3'd2: r = {1'b0, a & b};
            3'd3: r = {1'b0, a | b};
            3'd4: r = {1'b0, a ^ b};
            3'd5: r = {1'b0, ~a};
            3'd6: r = {1'b0, a[2:0], 1'b0};
            default: r = {2'b0, a[3:1]};
        endcase
    end
    assign y     = r[3:0];
    assign carry = r[4];
    assign zero  = (r[3:0] == 4'b0);
endmodule
