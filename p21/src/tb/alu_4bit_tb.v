`timescale 1ns/1ps

module alu_4bit_tb;

reg [3:0] A;
reg [3:0] B;
reg [2:0] SEL;

wire [3:0] Y;
wire Cout;
wire Zero;

alu_4bit DUT (
    .A(A),
    .B(B),
    .SEL(SEL),
    .Y(Y),
    .Cout(Cout),
    .Zero(Zero)
);

initial begin

    $dumpfile("alu_4bit.vcd");
    $dumpvars(0, alu_4bit_tb);

    $display("------------------------------------------------");
    $display(" 4-BIT ALU SIMULATION");
    $display("------------------------------------------------");
    $display("Time\tA\tB\tSEL\tY\tCout\tZero");

    // Addition
    A = 4'b1010;
    B = 4'b0011;
    SEL = 3'b000;
    #10;
    $display("%0t\t%b\t%b\t%b\t%b\t%b\t%b",
             $time,A,B,SEL,Y,Cout,Zero);

    // Subtraction
    SEL = 3'b001;
    #10;
    $display("%0t\t%b\t%b\t%b\t%b\t%b\t%b",
             $time,A,B,SEL,Y,Cout,Zero);

    // AND
    SEL = 3'b010;
    #10;
    $display("%0t\t%b\t%b\t%b\t%b\t%b\t%b",
             $time,A,B,SEL,Y,Cout,Zero);

    // OR
    SEL = 3'b011;
    #10;
    $display("%0t\t%b\t%b\t%b\t%b\t%b\t%b",
             $time,A,B,SEL,Y,Cout,Zero);

    // XOR
    SEL = 3'b100;
    #10;
    $display("%0t\t%b\t%b\t%b\t%b\t%b\t%b",
             $time,A,B,SEL,Y,Cout,Zero);

    // NOT
    SEL = 3'b101;
    #10;
    $display("%0t\t%b\t%b\t%b\t%b\t%b\t%b",
             $time,A,B,SEL,Y,Cout,Zero);

    // Left Shift
    SEL = 3'b110;
    #10;
    $display("%0t\t%b\t%b\t%b\t%b\t%b\t%b",
             $time,A,B,SEL,Y,Cout,Zero);

    // Right Shift
    SEL = 3'b111;
    #10;
    $display("%0t\t%b\t%b\t%b\t%b\t%b\t%b",
             $time,A,B,SEL,Y,Cout,Zero);

    $finish;

end

endmodule