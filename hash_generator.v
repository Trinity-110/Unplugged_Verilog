module hash_generator(
    input [511:0] pixels,   // 64 pixels × 8 bits = 512 bits
    output reg [63:0] hash
);

integer i;

always @(*) begin
    for (i = 0; i < 63; i = i + 1) begin
        if (pixels[i*8 +: 8] > pixels[(i+1)*8 +: 8])
            hash[i] = 1;
        else
            hash[i] = 0;
    end
    hash[63] = 0;
end

endmodule