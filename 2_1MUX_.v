module tb_mux2;

reg a, b, select_line;
wire y;

mux2 uut (.a(a), .b(b), .select_line(select_line), .y(y));

initial begin
    $monitor("t=%0t a=%b b=%b sel=%b y=%b", $time, a, b, select_line, y);

    a=0; b=0; select_line=0; #10;
    a=0; b=1; select_line=0; #10;
    a=1; b=0; select_line=0; #10;
    a=1; b=1; select_line=0; #10;

    a=0; b=0; select_line=1; #10;
    a=0; b=1; select_line=1; #10;
    a=1; b=0; select_line=1; #10;
    a=1; b=1; select_line=1; #10;

    $finish;
end

endmodule