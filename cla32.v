//====================================================
// 4-bit Carry Look-Ahead Adder
//====================================================

module cla4 (
    input  [3:0] A,
    input  [3:0] B,
    input        Cin,

    output [3:0] Sum,
    output       Cout,

    // Group Propagate and Group Generate
    output       PG,
    output       GG
);

    wire [3:0] P;
    wire [3:0] G;
    wire [4:0] C;

    // -----------------------------------------------
    // Bit Propagate and Generate
    // -----------------------------------------------
    assign P = A ^ B;
    assign G = A & B;

    // Input carry
    assign C[0] = Cin;

    // -----------------------------------------------
    // Carry Look-Ahead Equations
    // -----------------------------------------------

    assign C[1] = G[0] |
                  (P[0] & C[0]);

    assign C[2] = G[1] |
                  (P[1] & G[0]) |
                  (P[1] & P[0] & C[0]);

    assign C[3] = G[2] |
                  (P[2] & G[1]) |
                  (P[2] & P[1] & G[0]) |
                  (P[2] & P[1] & P[0] & C[0]);

    assign C[4] = G[3] |
                  (P[3] & G[2]) |
                  (P[3] & P[2] & G[1]) |
                  (P[3] & P[2] & P[1] & G[0]) |
                  (P[3] & P[2] & P[1] & P[0] & C[0]);

    // -----------------------------------------------
    // Sum
    // -----------------------------------------------
    assign Sum = P ^ C[3:0];

    // Carry out of 4-bit block
    assign Cout = C[4];

    // -----------------------------------------------
    // Group Propagate
    // PG = P3 P2 P1 P0
    // -----------------------------------------------
    assign PG = P[3] & P[2] & P[1] & P[0];

    // -----------------------------------------------
    // Group Generate
    // GG = G3 + P3G2 + P3P2G1 + P3P2P1G0
    // -----------------------------------------------
    assign GG = G[3] |
                (P[3] & G[2]) |
                (P[3] & P[2] & G[1]) |
                (P[3] & P[2] & P[1] & G[0]);

endmodule


//====================================================
// 32-bit Complete Carry Look-Ahead Adder
//====================================================

module cla32 (
    input  [31:0] A,
    input  [31:0] B,
    input         Cin,

    output [31:0] Sum,
    output        Cout
);

    // -----------------------------------------------
    // Block Propagate and Generate
    // -----------------------------------------------
    wire [7:0] PG;
    wire [7:0] GG;

    // Carry entering each 4-bit block
    wire [8:0] C;

    assign C[0] = Cin;


    //================================================
    // 8 × 4-bit CLA blocks
    //================================================

    cla4 CLA0 (
        .A    (A[3:0]),
        .B    (B[3:0]),
        .Cin  (C[0]),
        .Sum  (Sum[3:0]),
        .Cout (),
        .PG   (PG[0]),
        .GG   (GG[0])
    );

    cla4 CLA1 (
        .A    (A[7:4]),
        .B    (B[7:4]),
        .Cin  (C[1]),
        .Sum  (Sum[7:4]),
        .Cout (),
        .PG   (PG[1]),
        .GG   (GG[1])
    );

    cla4 CLA2 (
        .A    (A[11:8]),
        .B    (B[11:8]),
        .Cin  (C[2]),
        .Sum  (Sum[11:8]),
        .Cout (),
        .PG   (PG[2]),
        .GG   (GG[2])
    );

    cla4 CLA3 (
        .A    (A[15:12]),
        .B    (B[15:12]),
        .Cin  (C[3]),
        .Sum  (Sum[15:12]),
        .Cout (),
        .PG   (PG[3]),
        .GG   (GG[3])
    );

    cla4 CLA4 (
        .A    (A[19:16]),
        .B    (B[19:16]),
        .Cin  (C[4]),
        .Sum  (Sum[19:16]),
        .Cout (),
        .PG   (PG[4]),
        .GG   (GG[4])
    );

    cla4 CLA5 (
        .A    (A[23:20]),
        .B    (B[23:20]),
        .Cin  (C[5]),
        .Sum  (Sum[23:20]),
        .Cout (),
        .PG   (PG[5]),
        .GG   (GG[5])
    );

    cla4 CLA6 (
        .A    (A[27:24]),
        .B    (B[27:24]),
        .Cin  (C[6]),
        .Sum  (Sum[27:24]),
        .Cout (),
        .PG   (PG[6]),
        .GG   (GG[6])
    );

    cla4 CLA7 (
        .A    (A[31:28]),
        .B    (B[31:28]),
        .Cin  (C[7]),
        .Sum  (Sum[31:28]),
        .Cout (),
        .PG   (PG[7]),
        .GG   (GG[7])
    );


    //================================================
    // SECOND-LEVEL CARRY LOOK-AHEAD
    //================================================

    // Carry into block 1
    assign C[1] = GG[0] |
                  (PG[0] & C[0]);

    // Carry into block 2
    assign C[2] = GG[1] |
                  (PG[1] & GG[0]) |
                  (PG[1] & PG[0] & C[0]);

    // Carry into block 3
    assign C[3] = GG[2] |
                  (PG[2] & GG[1]) |
                  (PG[2] & PG[1] & GG[0]) |
                  (PG[2] & PG[1] & PG[0] & C[0]);

    // Carry into block 4
    assign C[4] = GG[3] |
                  (PG[3] & GG[2]) |
                  (PG[3] & PG[2] & GG[1]) |
                  (PG[3] & PG[2] & PG[1] & GG[0]) |
                  (PG[3] & PG[2] & PG[1] & PG[0] & C[0]);

    // Carry into block 5
    assign C[5] = GG[4] |
                  (PG[4] & GG[3]) |
                  (PG[4] & PG[3] & GG[2]) |
                  (PG[4] & PG[3] & PG[2] & GG[1]) |
                  (PG[4] & PG[3] & PG[2] & PG[1] & GG[0]) |
                  (PG[4] & PG[3] & PG[2] & PG[1] & PG[0] & C[0]);

    // Carry into block 6
    assign C[6] = GG[5] |
                  (PG[5] & GG[4]) |
                  (PG[5] & PG[4] & GG[3]) |
                  (PG[5] & PG[4] & PG[3] & GG[2]) |
                  (PG[5] & PG[4] & PG[3] & PG[2] & GG[1]) |
                  (PG[5] & PG[4] & PG[3] & PG[2] & PG[1] & GG[0]) |
                  (PG[5] & PG[4] & PG[3] & PG[2] & PG[1] & PG[0] & C[0]);

    // Carry into block 7
    assign C[7] = GG[6] |
                  (PG[6] & GG[5]) |
                  (PG[6] & PG[5] & GG[4]) |
                  (PG[6] & PG[5] & PG[4] & GG[3]) |
                  (PG[6] & PG[5] & PG[4] & PG[3] & GG[2]) |
                  (PG[6] & PG[5] & PG[4] & PG[3] & PG[2] & GG[1]) |
                  (PG[6] & PG[5] & PG[4] & PG[3] & PG[2] & PG[1] & GG[0]) |
                  (PG[6] & PG[5] & PG[4] & PG[3] & PG[2] & PG[1] & PG[0] & C[0]);

    // Final carry out
    assign C[8] = GG[7] |
                  (PG[7] & GG[6]) |
                  (PG[7] & PG[6] & GG[5]) |
                  (PG[7] & PG[6] & PG[5] & GG[4]) |
                  (PG[7] & PG[6] & PG[5] & PG[4] & GG[3]) |
                  (PG[7] & PG[6] & PG[5] & PG[4] & PG[3] & GG[2]) |
                  (PG[7] & PG[6] & PG[5] & PG[4] & PG[3] & PG[2] & GG[1]) |
                  (PG[7] & PG[6] & PG[5] & PG[4] & PG[3] & PG[2] & PG[1] & GG[0]) |
                  (PG[7] & PG[6] & PG[5] & PG[4] & PG[3] & PG[2] & PG[1] & PG[0] & C[0]);

    assign Cout = C[8];

endmodule