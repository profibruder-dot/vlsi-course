module demux1to4 (
    input  wire d,
    input  wire [1:0] sel,
    output wire [3:0] y
);
    assign y = {3'b000, d} << sel;
endmodule
