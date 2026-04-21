`timescale 1ns/1ps

module tb_t_ff;

reg t, clk;
wire q;

t_ff uut (.t(t), .clk(clk), .q(q));


initial begin
    clk = 0;
    forever #5 clk = ~clk;   
end

initial begin
    $monitor("t=%0t t_in=%b q=%b", $time, t, q);

    t = 0; #10;
    t = 1; #20;
    t = 0; #10;
    t = 1; #20;

    $finish;
end

endmodule