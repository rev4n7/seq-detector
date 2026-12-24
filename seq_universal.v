// Detects any 4-bit pattern, overlapping. pattern[3] arrives first
module seq_universal(
    input clk,
    input areset,
    input in,
    input [3:0] pattern,
    output out);

    reg [2:0] last3;     // the last 3 bits seen
    reg [1:0] count;     // how many bits so far, stops at 3

    always @(posedge clk or posedge areset)
        if (areset) begin
            last3 <= 3'd0;
            count <= 0;
        end
        else begin
            last3 <= { last3 , in };               // newest bit enters on the right
            if (count != 3) count <= count + 1;       // stop counting at 3
        end

    assign out = (count == 3) & ({last3, in} == pattern);
endmodule