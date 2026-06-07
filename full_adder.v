// 4-bit Registered Full Adder
// Inputs registered on clock edge, combinational addition, output registered

module full_adder (A, B, C_in, C_out, Clock, SUM);

input [3:0] A, B;
input Clock, C_in;
output reg [3:0] SUM;
output reg C_out;

// Internal registers
reg [3:0] reg1, reg2, sum_i;
reg c_in, c_out;

// Register inputs on rising clock edge
always @(posedge Clock) begin
    reg1 <= A;
    reg2 <= B;
    c_in <= C_in;
end

// Register outputs on rising clock edge
always @(posedge Clock) begin
    SUM   <= sum_i;
    C_out <= c_out;
end

// Combinational 4-bit addition
always @* begin
    {c_out, sum_i} = reg1 + reg2 + c_in;
end

endmodule
