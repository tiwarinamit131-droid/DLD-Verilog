module tb_sr_ff;

reg S, R, clk;
wire Q;

sr_ff uut (.S(S), .R(R), .clk(clk), .Q(Q));

always #5 clk = ~clk;  

initial begin
    $monitor("Time=%0t | S=%b R=%b | Q=%b", $time, S, R, Q);

    clk=0;
    S=0; R=0;
    #10 S=1; R=0;
    #10 S=0; R=0;
    #10 S=0; R=1;
    #10 S=0; R=0;
    #10 S=1; R=1;
    #10 $finish;
end

endmodule