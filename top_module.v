module top_module(
    input [511:0] img1,
    input [511:0] img2,
    input [6:0] threshold,
    output [63:0] hash1,
    output [63:0] hash2,
    output [6:0] distance,
    output duplicate
);

hash_generator HG1 (.pixels(img1), .hash(hash1));
hash_generator HG2 (.pixels(img2), .hash(hash2));

hamming_distance HD (.hash1(hash1), .hash2(hash2), .distance(distance));

assign duplicate = (distance < threshold);

endmodule