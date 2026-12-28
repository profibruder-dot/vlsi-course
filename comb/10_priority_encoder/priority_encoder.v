module priority_encoder (
    input  wire [7:0] d,
    output wire [2:0] y,
    output wire valid
);
    // highest input wins
    assign y = d[7] ? 3'd7 : d[6] ? 3'd6 : d[5] ? 3'd5 : d[4] ? 3'd4 :
               d[3] ? 3'd3 : d[2] ? 3'd2 : d[1] ? 3'd1 : 3'd0;
    assign valid = |d;
endmodule
