`timescale 1ns/1ps

module tb_ms_d_ff;

reg d, clk;
wire q;

ms_d_ff uut (.d(d), .clk(clk), .q(q));


initial begin
    clk = 0;
    forever #5 clk = ~clk;   
end


initial begin
    $monitor("t=%0t d=%b q=%b", $time, d, q);

    d = 0; #10;
    d = 1; #10;
    d = 0; #10;
    d = 1; #10;

    $finish;
end

endmodule