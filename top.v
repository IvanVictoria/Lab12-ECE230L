module top(
    input btnU, btnC,
    output [6:0] led
);

ripple ripple (
    .CLK(btnC),
    .Reset(btnU),
    .q(led[2:0])
);

modulo modulo (
    .CLK(btnC),
    .Reset(btnU),
    .c(led[5:3]),
    .out(led[6])
);

endmodule