module modulo(
    input CLK, Reset,
    output [2:0] c,
    output out
    );

wire Cout [1:0] ;
wire [2:0] addersum;

full_adder fa0 (
    .A(c[0]),
    .B(1'b1),
    .Cin(1'b0),         
    .Y(addersum[0]),
    .Cout(Cout[0])
);

full_adder fa1 (
    .A(c[1]),
    .B(1'b0),
    .Cin(Cout[0]),
    .Y(addersum[1]),
    .Cout(Cout[1])
);

full_adder fa2 (
    .A(c[2]),
    .B(1'b0),
    .Cin(Cout[1]),
    .Y(addersum[2]),
    .Cout()
);

//wire compReset = (c[0] & ~c[1]& c[2]) | Reset;
assign flip = five ^ c;
assign five =(c == 3'b101);
wire [2:0] states;
assign states = (five ? 3'b000:addersum);
D_ff dffcout0(
    .D(states[0]),
    .CLK(CLK),
    .RESET(Reset),
    .Q(c[0])
);

D_ff dffcout1(
    .D(states[1]),
    .CLK(CLK),
    .RESET(Reset),
    .Q(c[1])
);

D_ff dffcout2(
    .D(states[2]),
    .CLK(CLK),
    .RESET(Reset),
    .Q(c[2])
);


D_ff dffout (
    .D(flip),
    .CLK(CLK),
    .RESET(Reset),
    .Q(out)
);
endmodule
