`timescale 1ns/1ps


module d_ff (
    input d, clk,
    output reg q
);
    initial q = 0;

    always @(posedge clk)
        q <= d;
endmodule



module ms_d_ff (
    input d, clk,
    output q
);

    wire qm;

    
    d_ff master (.d(d),  .clk(~clk), .q(qm));


    d_ff slave  (.d(qm), .clk(clk),  .q(q));

endmodule