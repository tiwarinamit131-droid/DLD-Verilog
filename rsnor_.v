module tb_rs_latch;

    reg S, R;
    wire Q, Qbar;

    rs_latch uut (.S(S), .R(R), .Q(Q), .Qbar(Qbar));

    initial begin
        $dumpfile("rs.vcd");
        $dumpvars(0, tb_rs_latch);

       
        $display("======================================");
        $display(" Time\tS\tR\tQ\tQbar");
        $display("======================================");

       
        $monitor("%4t\t%b\t%b\t%b\t%b", $time, S, R, Q, Qbar);

        
        S = 0; R = 0;
        #10 S = 1; R = 0;
        #10 S = 0; R = 0;
        #10 S = 0; R = 1;
        #10 S = 0; R = 0;
        #10 S = 1; R = 1;

        #10 $finish;
    end

endmodule