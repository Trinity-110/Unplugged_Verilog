`timescale 1ns/1ps

module testbench;

reg [511:0] img1;
reg [511:0] img2;
reg [6:0] threshold;

wire [63:0] hash1;
wire [63:0] hash2;
wire [6:0] distance;
wire duplicate;

integer i;

top_module uut (
    .img1(img1),
    .img2(img2),
    .threshold(threshold),
    .hash1(hash1),
    .hash2(hash2),
    .distance(distance),
    .duplicate(duplicate)
);

initial begin

    // CASE 1: SIMILAR IMAGES
    for (i = 0; i < 64; i = i + 1) begin
        img1[i*8 +: 8] = 100 + i;
        img2[i*8 +: 8] = 102 + i;
    end

    threshold = 10;

    #20;

    // CASE 2: DIFFERENT IMAGES
    for (i = 0; i < 64; i = i + 1) begin
        img1[i*8 +: 8] = i;
        img2[i*8 +: 8] = 200 - i;
    end

    #20;

    $finish;

end

endmodule