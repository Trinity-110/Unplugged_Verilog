module hamming_distance(
    input [63:0] hash1,
    input [63:0] hash2,
    output reg [6:0] distance
);

integer i;

always @(*) begin
    distance = 0;
    for (i = 0; i < 64; i = i + 1) begin
        if (hash1[i] != hash2[i])
            distance = distance + 1;
    end
end

endmodule