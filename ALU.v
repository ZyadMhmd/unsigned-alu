module ALU(
input [15:0] A,
input [15:0] B,
input [3:0] ALU_FUN,
input clk,
output reg [15:0] ALU_OUT,
output reg Carry_Flag,
output reg Arith_Flag,
output reg Logic_Flag,
output reg CMP_Flag,
output reg Shift_Flag
);

always @(posedge clk)
begin
    case (ALU_FUN)
    
    // Addition with carry detection
    4'b0000: begin
        {Carry_Flag, ALU_OUT} <= A + B;
        Arith_Flag <= 1;
        Logic_Flag <= 0;
        CMP_Flag   <= 0;
        Shift_Flag <= 0;
    end
    
    // Subtraction with borrow detection
    4'b0001: begin
        ALU_OUT    <= A - B;
        Carry_Flag <= (A < B) ? 1 : 0; // borrow flag
        Arith_Flag <= 1;
        Logic_Flag <= 0;
        CMP_Flag   <= 0;
        Shift_Flag <= 0;
    end

    // Multiplication
    4'b0010: begin
        ALU_OUT    <= A * B;
        Arith_Flag <= 1;
        Carry_Flag <= 0;
        Logic_Flag <= 0;
        CMP_Flag   <= 0;
        Shift_Flag <= 0;
    end

    // Division
    4'b0011: begin
        ALU_OUT    <= A / B;
        Arith_Flag <= 1;
        Carry_Flag <= 0;
        Logic_Flag <= 0;
        CMP_Flag   <= 0;
        Shift_Flag <= 0;
    end

    // AND
    4'b0100: begin
        ALU_OUT    <= A & B;
        Logic_Flag <= 1;
        Carry_Flag <= 0;
        Arith_Flag <= 0;
        CMP_Flag   <= 0;
        Shift_Flag <= 0;
    end

    // OR
    4'b0101: begin
        ALU_OUT    <= A | B;
        Logic_Flag <= 1;
        Carry_Flag <= 0;
        Arith_Flag <= 0;
        CMP_Flag   <= 0;
        Shift_Flag <= 0;
    end

    // NAND
    4'b0110: begin
        ALU_OUT    <= ~(A & B);
        Logic_Flag <= 1;
        Carry_Flag <= 0;
        Arith_Flag <= 0;
        CMP_Flag   <= 0;
        Shift_Flag <= 0;
    end

    // NOR
    4'b0111: begin
        ALU_OUT    <= ~(A | B);
        Logic_Flag <= 1;
        Carry_Flag <= 0;
        Arith_Flag <= 0;
        CMP_Flag   <= 0;
        Shift_Flag <= 0;
    end

    // XOR
    4'b1000: begin
        ALU_OUT    <= A ^ B;
        Logic_Flag <= 1;
        Carry_Flag <= 0;
        Arith_Flag <= 0;
        CMP_Flag   <= 0;
        Shift_Flag <= 0;
    end

    // XNOR
    4'b1001: begin
        ALU_OUT    <= ~(A ^ B);
        Logic_Flag <= 1;
        Carry_Flag <= 0;
        Arith_Flag <= 0;
        CMP_Flag   <= 0;
        Shift_Flag <= 0;
    end

    // Equal compare
    4'b1010: begin
        ALU_OUT    <= (A == B) ? 16'b1 : 16'b0;
        CMP_Flag   <= 1;
        Carry_Flag <= 0;
        Arith_Flag <= 0;
        Logic_Flag <= 0;
        Shift_Flag <= 0;
    end

    // Greater than compare
    4'b1011: begin
        ALU_OUT    <= (A > B) ? 16'b10 : 16'b0;
        CMP_Flag   <= 1;
        Carry_Flag <= 0;
        Arith_Flag <= 0;
        Logic_Flag <= 0;
        Shift_Flag <= 0;
    end

    // Less than compare
    4'b1100: begin
        ALU_OUT    <= (A < B) ? 16'b11 : 16'b0;
        CMP_Flag   <= 1;
        Carry_Flag <= 0;
        Arith_Flag <= 0;
        Logic_Flag <= 0;
        Shift_Flag <= 0;
    end

    // Shift right
    4'b1101: begin
        ALU_OUT    <= A >> 1;
        Shift_Flag <= 1;
        Carry_Flag <= 0;
        Arith_Flag <= 0;
        Logic_Flag <= 0;
        CMP_Flag   <= 0;
    end

    // Shift left
    4'b1110: begin
        ALU_OUT    <= A << 1;
        Shift_Flag <= 1;
        Carry_Flag <= 0;
        Arith_Flag <= 0;
        Logic_Flag <= 0;
        CMP_Flag   <= 0;
    end

    // Default
    default: begin
        ALU_OUT    <= 16'b0;
        Carry_Flag <= 0;
        Arith_Flag <= 0;
        Logic_Flag <= 0;
        CMP_Flag   <= 0;
        Shift_Flag <= 0;
    end
    
    endcase
end

endmodule

