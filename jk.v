module jk_ff(
    input J,
    input K,
    input clk,
    output reg Q
);

always @(posedge clk) begin
    Q <= (J & ~Q) | (~K & Q);
end
endmodule