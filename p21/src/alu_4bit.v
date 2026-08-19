module alu_4bit (
    input  [3:0] A,
    input  [3:0] B,
    input  [2:0] SEL,
    output reg [3:0] Y,
    output reg       Cout,
    output           Zero
);

always @(*) begin
    Y = 4'b0000;
    Cout = 1'b0;

    case (SEL)

        3'b000: begin
            {Cout, Y} = A + B;
        end

        3'b001: begin
            Y = A - B;
        end

        3'b010: begin
            Y = A & B;
        end

        3'b011: begin
            Y = A | B;
        end

        3'b100: begin
            Y = A ^ B;
        end

        3'b101: begin
            Y = ~A;
        end

        3'b110: begin
            Y = A << 1;
        end

        3'b111: begin
            Y = A >> 1;
        end

        default: begin
            Y = 4'b0000;
            Cout = 1'b0;
        end

    endcase
end

assign Zero = (Y == 4'b0000);

endmodule