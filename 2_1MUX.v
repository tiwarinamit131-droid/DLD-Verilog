module mux2 (
    input a, b, select_line,
    output y
);

assign y = select_line ? b : a;

endmodule