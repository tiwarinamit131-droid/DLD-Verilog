module nor_tb;
reg a;
reg b;
wire y;


nor2 uut(
    .a(a),
    .b(b),
    .y(y)
);

initial begin
    a = 0; b = 0;
    #10;
    a = 1; b = 0;
    #10;
    a = 0; b = 1;
    #10;
    a = 1; b = 1;
    #10;
    $finish;
end

initial begin
    $monitor("Time=%0t | A=%b B=%b | Y=%b", $time, a, b, y);
end

endmodule