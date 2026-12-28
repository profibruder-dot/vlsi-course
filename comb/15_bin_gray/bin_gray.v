module bin_gray (
    input  wire [3:0] bin,
    output wire [3:0] gray,
    output wire [3:0] back
);
    assign gray = bin ^ (bin >> 1);
    assign back[3] = gray[3];
    assign back[2] = back[3] ^ gray[2];
    assign back[1] = back[2] ^ gray[1];
    assign back[0] = back[1] ^ gray[0];
endmodule
