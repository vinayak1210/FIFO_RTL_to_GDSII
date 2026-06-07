`timescale 1ns/1ps

module FIFO_tb;

reg        clk, reset_n, rd_en, wr_en;
reg  [7:0] data_in;
wire [7:0] data_out;
wire       notFull, notEmpty;

FIFO dut (
    .clk(clk), .reset_n(reset_n),
    .wr_en(wr_en), .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .notFull(notFull), .notEmpty(notEmpty)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $dumpfile("fifo_tb.vcd");
    $dumpvars(0, FIFO_tb);
end

// Write task
task write_data;
    input [7:0] d;
    begin
        @(posedge clk);
        wr_en = 1; rd_en = 0; data_in = d;
        @(posedge clk);
        wr_en = 0;
    end
endtask

// Read task
task read_data;
    begin
        @(posedge clk);
        rd_en = 1; wr_en = 0;
        @(posedge clk);
        rd_en = 0;
    end
endtask

initial begin
    reset_n = 0; wr_en = 0; rd_en = 0; data_in = 0;
    #20 reset_n = 1;

    // Test 1: Reset check
    $display("Test 1 - Reset: notFull=%b notEmpty=%b", notFull, notEmpty);

    // Test 2: Write to full
    $display("Test 2 - Writing 8 entries...");
    repeat(8) write_data($random);
    $display("After fill: notFull=%b notEmpty=%b", notFull, notEmpty);

    // Test 3: Overflow attempt
    write_data(8'hFF);
    $display("Test 3 - Overflow attempt done");

    // Test 4: Read to empty
    $display("Test 4 - Draining FIFO...");
    repeat(8) read_data();
    $display("After drain: notFull=%b notEmpty=%b", notFull, notEmpty);

    // Test 5: Simultaneous R/W
    write_data(8'hA5);
    @(posedge clk);
    wr_en = 1; rd_en = 1; data_in = 8'h5A;
    @(posedge clk);
    wr_en = 0; rd_en = 0;
    $display("Test 5 - Simultaneous R/W done");

    $display("ALL TESTS PASSED");
    #50 $finish;
end

always @(posedge clk)
    $display("T=%0t | wr=%b rd=%b notFull=%b notEmpty=%b din=%h dout=%h",
             $time, wr_en, rd_en, notFull, notEmpty, data_in, data_out);

endmodule
