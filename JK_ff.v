 module JK_ff(
    input J, K, CLK, RESET,
    output Q, Qnot
);
    wire D;
    assign D = (J & Qnot) | (~K & Q);
    
    D_ff JK_D_ff(
        .D(D),
        .CLK(CLK),
        .RESET(RESET),
        .Q(Q),
        .Qnot(Qnot)
    );
endmodule