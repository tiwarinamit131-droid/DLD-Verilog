module tb_jk_ff;

reg J, K, clk;
wire Q;

jk_ff uut (.J(J), .K(K), .clk(clk), .Q(Q));

always #5 clk = ~clk;

initial begin
    $monitor("Time=%0t | J=%b K=%b | Q=%b", $time, J, K, Q);

    clk=0;
    J=0; K=0;
    #10 J=1; K=0;
    #10 J=0; K=1;
    #10 J=1; K=1;
    #10 J=0; K=0;
    #10 $finish;
end

endmodule