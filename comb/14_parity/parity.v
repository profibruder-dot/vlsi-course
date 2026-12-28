module parity (
    input  wire [7:0] d,
    output wire even_bit,
    output wire odd_bit
);
    assign even_bit = ^d;
    assign odd_bit  = ~^d;
endmodule
