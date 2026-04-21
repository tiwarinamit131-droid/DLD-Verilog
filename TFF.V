module t_ff (
    input t,
    input clk,
    output reg q
);


initial q = 0;

always @(posedge clk) begin
    if (t == 1)
        q <= ~q;   // toggle
    
end

endmodule