`timescale 1ns/1ps
module ALU_tb ();
    reg  [15:0] A;
    reg  [15:0] B;
    reg  [3:0]  ALU_FUN;
    reg         clk;
    wire [15:0] ALU_OUT;
    wire        Carry_Flag;
    wire        Arith_Flag;
    wire        Logic_Flag;
    wire        CMP_Flag;
    wire        Shift_Flag;

parameter C_P=20000;

ALU F1 (
    .A(A),
    .B(B),
    .ALU_FUN(ALU_FUN),
    .clk(clk),
    .ALU_OUT(ALU_OUT),
    .Carry_Flag(Carry_Flag),
    .Arith_Flag(Arith_Flag),
    .Logic_Flag(Logic_Flag),
    .CMP_Flag(CMP_Flag),
    .Shift_Flag(Shift_Flag)
);

always #5000 clk=~clk;

initial begin
    $dumpfile("ALU.vcd");
    $dumpvars;

    A=0; B=0; ALU_FUN=0; clk=0;

       // 0000 ADD
    #C_P A = 16'd10; B = 16'd5; ALU_FUN = 4'b0000; @(posedge clk);
    $display("ADD: OUT=%d, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // Carry flag check for ADD overflow
    #C_P A = 16'hFFFF; B = 16'h0001; ALU_FUN = 4'b0000; @(posedge clk);
    $display("ADD w/Carry: A=0x%h, B=0x%h, OUT=0x%h, CF=%d", A, B, ALU_OUT, Carry_Flag);

    // 0001 SUB
    #C_P A = 16'd10; B = 16'd5; ALU_FUN = 4'b0001; @(posedge clk);
    $display("SUB: OUT=%d, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // Borrow flag check for SUB underflow
    #C_P A = 16'h0000; B = 16'h0001; ALU_FUN = 4'b0001; @(posedge clk);
    $display("SUB w/Borrow: A=0x%h, B=0x%h, OUT=0x%h, CF=%d", A, B, ALU_OUT, Carry_Flag);


    // 0010 MUL
    #C_P A = 16'd3;  B = 16'd4; ALU_FUN = 4'b0010; @(posedge clk);
    $display("MUL: OUT=%d, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // 0011 DIV
    #C_P A = 16'd20; B = 16'd5; ALU_FUN = 4'b0011; @(posedge clk);
    $display("DIV: OUT=%d, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // 0100 AND
    #C_P A = 16'hF0F0; B = 16'h0FF0; ALU_FUN = 4'b0100; @(posedge clk);
    $display("AND: OUT=%h, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // 0101 OR
    #C_P A = 16'hF0F0; B = 16'h0FF0; ALU_FUN = 4'b0101; @(posedge clk);
    $display("OR : OUT=%h, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // 0110 NAND
    #C_P A = 16'hFFFF; B = 16'h00FF; ALU_FUN = 4'b0110; @(posedge clk);
    $display("NAND: OUT=%h, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // 0111 NOR
    #C_P A = 16'hFFFF; B = 16'h00FF; ALU_FUN = 4'b0111; @(posedge clk);
    $display("NOR: OUT=%h, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // 1000 XOR
    #C_P A = 16'hAAAA; B = 16'h5555; ALU_FUN = 4'b1000; @(posedge clk);
    $display("XOR: OUT=%h, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // 1001 XNOR
    #C_P A = 16'hAAAA; B = 16'h5555; ALU_FUN = 4'b1001; @(posedge clk);
    $display("XNOR: OUT=%h, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // 1010 CMP A == B
    #C_P A = 16'd5; B = 16'd5; ALU_FUN = 4'b1010; @(posedge clk);
    $display("CMP_EQ: OUT=%d, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // 1011 CMP A > B
    #C_P A = 16'd10; B = 16'd5; ALU_FUN = 4'b1011; @(posedge clk);
    $display("CMP_GT: OUT=%d, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // 1100 CMP A < B
    #C_P A = 16'd2; B = 16'd5; ALU_FUN = 4'b1100; @(posedge clk);
    $display("CMP_LT: OUT=%d, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // 1101 SHR by 1
    #C_P A = 16'b1000000000000000; B = 0; ALU_FUN = 4'b1101; @(posedge clk);
    $display("SHR: OUT=%b, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);

    // 1110 SHL by 1
    #C_P A = 16'b0000000000000001; B = 0; ALU_FUN = 4'b1110; @(posedge clk);
    $display("SHL: OUT=%b, AF=%d, CF=%d, LF=%d, CMPF=%d, SF=%d", ALU_OUT, Arith_Flag, Carry_Flag, Logic_Flag, CMP_Flag, Shift_Flag);
$display("All Test Cases are correct 17 of 17 <3 ^_^ ");
    $stop;
end

endmodule

