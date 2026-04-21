module tb_mux8;

reg [7:0] d;
reg [2:0] sel;
wire y;

mux8to1 uut (.d(d), .sel(sel), .y(y));

initial begin
    $monitor("t=%0t sel=%b y=%b", $time, sel, y);

    d = 8'b10101010;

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