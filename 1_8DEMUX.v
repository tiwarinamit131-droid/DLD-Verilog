module demux_1to8 (
    input d,
    input [2:0] sel,
    output reg [7:0] y
);

always @(*) begin
    y = 8'b00000000;
    y[sel] = d;
end

endmodule