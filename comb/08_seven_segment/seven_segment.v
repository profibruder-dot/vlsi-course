module seven_segment (
    input  wire [3:0] bcd,
    output wire [6:0] seg
);
    // seg = {g,f,e,d,c,b,a}, active high
    reg [6:0] r;
    always @(*) begin
        case (bcd)
            4'd0: r = 7'b0111111;
            4'd1: r = 7'b0000110;
            4'd2: r = 7'b1011011;
            4'd3: r = 7'b1001111;
            4'd4: r = 7'b1100110;
            4'd5: r = 7'b1101101;
            4'd6: r = 7'b1111101;
            4'd7: r = 7'b0000111;
            4'd8: r = 7'b1111111;
            4'd9: r = 7'b1101111;
            default: r = 7'b0000000;
        endcase
    end
    assign seg = r;
endmodule
