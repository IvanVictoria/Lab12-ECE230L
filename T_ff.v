module T_ff(
    input T, CLK, RESET,
    output Q, Qnot
);
    JK_ff T_JK_ff(
        .J(T),
        .K(T),
        .CLK(CLK),
        .RESET(RESET),
        .Q(Q),
        .Qnot(Qnot)
    );
endmodule