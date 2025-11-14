module D_ff(
    input D, CLK, RESET,
    output reg Q, Qnot
);
    
    always @(posedge CLK , posedge RESET) begin
        if (RESET) begin
            Q <= 0;
            Qnot <= 1;
            end else begin
        Q <= D;
        Qnot <= ~D;
    end
end

endmodule