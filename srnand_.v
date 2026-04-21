module tb_rs_latch_nand;

reg S, R;
wire Q, Qbar;

rs_latch_nand uut (.S(S), .R(R), .Q(Q), .Qbar(Qbar));

initial begin
    $monitor("Time=%0t | S=%b R=%b | Q=%b Qbar=%b", $time, S, R, Q, Qbar);

    S=1; R=1;   
    #10 S=0; R=1; 
    #10 S=1; R=1; 
    #10 S=1; R=0; 
    #10 S=1; R=1; 
    #10 S=0; R=0; 
    #10 $finish;
end

endmodule