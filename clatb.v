`timescale 1ns/1ns

module clatb;

    reg [31:0] A;
    reg [31:0] B;
    reg        Cin;

    wire [31:0] Sum;
    wire        Cout;

    cla32 uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin

        $dumpfile("cla32.vcd");
        $dumpvars(0, clatb);

        // Test 1
        A = 32'd10;
        B = 32'd20;
        Cin = 0;
        #10;

        // Test 2
        A = 32'd100;
        B = 32'd200;
        Cin = 0;
        #10;

        // Test 3
        A = 32'hFFFFFFFF;
        B = 32'd1;
        Cin = 0;
        #10;

        // Test 4
        A = 32'hAAAAAAAA;
        B = 32'h55555555;
        Cin = 0;
        #10;

        // Test 5
        A = 32'd50;
        B = 32'd75;
        Cin = 1;
        #10;

        $finish;
    end

endmodule