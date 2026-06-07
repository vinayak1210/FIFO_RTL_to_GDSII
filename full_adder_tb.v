`timescale 1ns/1ns
`include "full_adder.v"

module full_adder_tb;

reg [3:0] A, B;
reg Clock, C_in;
wire [3:0] SUM;
wire C_out;

// Instantiate DUT
full_adder dut (
    .A(A),
    .B(B),
    .Clock(Clock),
    .C_in(C_in),
    .SUM(SUM),
    .C_out(C_out)
);

// Clock: 10 ns period
initial Clock = 0;
always #5 Clock = ~Clock;

// Waveform dump
initial begin
    $dumpfile("full_adder_tb.vcd");
    $dumpvars(0, full_adder_tb);
end

// Stimulus
initial begin
    A = 0; B = 0; C_in = 0;

    // Test 1: 1 + 1 = 2
    #20 A = 4'b0001; B = 4'b0001; C_in = 0;
    #20 $display("A=%b B=%b Cin=%b | SUM=%b Cout=%b", A, B, C_in, SUM, C_out);

    // Test 2: 6 + 10 + 1 = 17 (SUM=0001, Cout=1)
    #20 A = 4'b0110; B = 4'b1010; C_in = 1;
    #20 $display("A=%b B=%b Cin=%b | SUM=%b Cout=%b", A, B, C_in, SUM, C_out);

    // Test 3: 8 + 15 + 1 = 24 (SUM=1000, Cout=1)
    #20 A = 4'b1000; B = 4'b1111; C_in = 1;
    #20 $display("A=%b B=%b Cin=%b | SUM=%b Cout=%b", A, B, C_in, SUM, C_out);

    // Test 4: max values 15 + 15 + 1 = 31 (SUM=1111, Cout=1)
    #20 A = 4'b1111; B = 4'b1111; C_in = 1;
    #20 $display("A=%b B=%b Cin=%b | SUM=%b Cout=%b", A, B, C_in, SUM, C_out);

    #20 $finish;
end

endmodule
