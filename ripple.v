module ripple(
    input CLK, Reset,
    output [2:0] q
    );  

T_ff tff0 (
    .T(1'b1),
    .CLK(CLK),
    .RESET(Reset),
    .Q(q[0])
);

T_ff tff1 (
    .T(1'b1),
    .CLK(q[0]),
    .RESET(Reset),
    .Q(q[1])
);

T_ff tff2 (
    .T(1'b1),
    .CLK(q[1]),
    .RESET(Reset),
    .Q(q[2])
);

endmodule