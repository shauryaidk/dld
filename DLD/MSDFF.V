module ms_d_ff (
    input d, clk,
    output q
);

wire qm;

d_ff master (.d(d), .clk(~clk), .q(qm));
d_ff slave  (.d(qm), .clk(clk),  .q(q));

endmodule