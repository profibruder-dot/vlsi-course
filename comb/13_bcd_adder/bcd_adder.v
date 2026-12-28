module bcd_adder (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire cin,
    output wire [3:0] sum,
    output wire cout
);
    wire [4:0] t = a + b + cin;
    wire [4:0] adj = (t > 5'd9) ? t + 5'd6 : t;
    assign sum  = adj[3:0];
    assign cout = (t > 5'd9);
endmodule
