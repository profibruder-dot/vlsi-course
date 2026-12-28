module barrel_shifter (
    input  wire [7:0] d,
    input  wire [2:0] amt,
    output wire [7:0] y
);
    // logical left shift in three stages: by 1, 2 and 4
    wire [7:0] s1 = amt[0] ? {d[6:0], 1'b0}  : d;
    wire [7:0] s2 = amt[1] ? {s1[5:0], 2'b0} : s1;
    assign y      = amt[2] ? {s2[3:0], 4'b0} : s2;
endmodule
