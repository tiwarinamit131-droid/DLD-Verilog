module mux2 (
    input a,
    input b,
    input select_line,
    output y
);

assign y = select_line ? b : a;

endmodule