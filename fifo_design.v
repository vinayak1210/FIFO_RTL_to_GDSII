// 8-deep, 8-bit Synchronous FIFO
// Features: separate read/write pointers, count-based full/empty flags
// Active-low synchronous reset, simultaneous read/write supported

module FIFO (
    input         clk,
    input         reset_n,   // active-low synchronous reset
    input         rd_en,
    input         wr_en,
    input  [7:0]  data_in,
    output reg [7:0] data_out,
    output reg    notFull,
    output reg    notEmpty
);

reg [7:0] mem [7:0];    // 8-entry memory
reg [2:0] rd_ptr;
reg [2:0] wr_ptr;
reg [3:0] count;        // 0 to 8

// Write logic
always @(posedge clk) begin
    if (!reset_n)
        wr_ptr <= 3'b000;
    else if (wr_en && notFull) begin
        mem[wr_ptr] <= data_in;
        wr_ptr <= wr_ptr + 1'b1;
    end
end

// Read logic
always @(posedge clk) begin
    if (!reset_n) begin
        rd_ptr   <= 3'b000;
        data_out <= 8'b0;
    end else if (rd_en && notEmpty) begin
        data_out <= mem[rd_ptr];
        rd_ptr   <= rd_ptr + 1'b1;
    end
end

// Count logic
always @(posedge clk) begin
    if (!reset_n)
        count <= 4'b0000;
    else begin
        case ({(wr_en && notFull), (rd_en && notEmpty)})
            2'b10:   count <= count + 1'b1; // write only
            2'b01:   count <= count - 1'b1; // read only
            default: count <= count;         // both or neither
        endcase
    end
end

// Status flags (combinational)
always @(*) begin
    notFull  = (count != 4'd8);
    notEmpty = (count != 4'd0);
end

endmodule
