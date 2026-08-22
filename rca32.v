module rca32 (
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,
    output [31:0] Sum,
    output        Cout
);

    wire [32:0] carry;

    assign carry[0] = Cin;

    genvar i;

    generate
        for (i = 0; i < 32; i = i + 1) begin : full_adders
            fulladder FA (
                .A(A[i]),
                .B(B[i]),
                .Cin(carry[i]),
                .Sum(Sum[i]),
                .Cout(carry[i+1])
            );
        end
    endgenerate

    assign Cout = carry[32];

endmodule