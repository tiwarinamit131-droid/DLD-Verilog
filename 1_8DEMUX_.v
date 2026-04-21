module tb_demux;

reg d;
reg [2:0] sel;
wire [7:0] y;

demux_1to8 uut (.d(d), .sel(sel), .y(y));

initial begin
    $monitor("t=%0t d=%b sel=%b y=%b", $time, d, sel, y);

    d=1;
    sel=0; #10;
    sel=1; #10;
    sel=2; #10;
    sel=3; #10;
    sel=4; #10;
    sel=5; #10;
    sel=6; #10;
    sel=7; #10;

    $finish;
end

endmodule