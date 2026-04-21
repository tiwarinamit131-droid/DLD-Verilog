module or2_tb;
reg p;
reg z;
wire r;
or2 ORGATE(
    .a(p),
    .b(z),
    .y(r)
);
initial begin
    p=0;z=0;
    #10;
    p=1;z=0;
    #10;
    p=0;z=1;
    #10;
    p=1;z=1;
    #10;
    $finish;
end
initial begin
    $monitor("Time=%0t | A=%b B=%b | Y=%b",$time,p,z,r);
end
endmodule
