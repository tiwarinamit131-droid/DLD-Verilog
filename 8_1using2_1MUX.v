module mux2 (
    input a, b, sel,
    output y
);
assign y = sel ? b : a;
endmodule


module mux8_using_2 (
    input [7:0] d,
    input [2:0] sel,
    output y
);

wire w1, w2, w3, w4, w5, w6;


mux2 m1(d[0], d[1], sel[0], w1);
mux2 m2(d[2], d[3], sel[0], w2);
mux2 m3(d[4], d[5], sel[0], w3);
mux2 m4(d[6], d[7], sel[0], w4);


mux2 m5(w1, w2, sel[1], w5);
mux2 m6(w3, w4, sel[1], w6);


mux2 m7(w5, w6, sel[2], y);

endmodule