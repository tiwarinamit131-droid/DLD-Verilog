module tb_d_latch;

reg d, en;
wire q;

d_latch uut (.d(d), .en(en), .q(q));

initial begin
    $monitor("t=%0t d=%b en=%b q=%b", $time, d, en, q);

    d=0; en=0; #10;
    d=1; en=0; #10;
    en=1; #10;
    d=0; #10;
    en=0; #10;

    $finish;
end

endmodule