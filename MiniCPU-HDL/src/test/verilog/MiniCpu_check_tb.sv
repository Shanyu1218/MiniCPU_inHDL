`timescale 1ns/1ps
module MiniCpu_check_tb;
  reg clk = 0, reset = 1;
  reg [5:0] index = 0;
  wire [31:0] pc, data;
  wire fault;
  MiniCpu dut(.clk(clk), .reset(reset), .io_pc(pc), .io_fault(fault),
              .io_inspectWord(index), .io_inspectData(data));
  always #5 clk = ~clk;
  task check_word(input [5:0] address, input [31:0] expected);
    begin
      index = address;
      #1;
      if (data !== expected) $fatal(1, "RAM word %d: %h expected %h", address, data, expected);
    end
  endtask
  initial begin
    repeat (2) @(negedge clk);
    reset = 0;
    repeat (16) begin
      @(negedge clk);
      if (fault !== 0) $fatal(1, "fault at PC %d", pc);
    end
    if (pc !== 52) $fatal(1, "unexpected PC %d", pc);
    check_word(0, 2);
    check_word(62, 2);
    check_word(63, 1);
    $display("PASS: seven-instruction regression");
    $finish;
  end
endmodule
