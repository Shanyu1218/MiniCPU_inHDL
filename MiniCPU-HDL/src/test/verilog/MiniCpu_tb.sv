`timescale 1ns/1ps
module MiniCpu_tb;
  reg clk = 0;
  reg reset = 1;
  reg [5:0] inspectWord = 0;
  wire [31:0] pc, inspectData;
  wire fault;
  MiniCpu dut(.clk(clk), .reset(reset), .io_pc(pc), .io_fault(fault),
              .io_inspectWord(inspectWord), .io_inspectData(inspectData));
  always #5 clk = ~clk;
  initial begin
    repeat (2) @(negedge clk);
    reset = 0;
    repeat (36) begin
      @(negedge clk);
      if (fault !== 0) $fatal(1, "fault at PC %h", pc);
    end
    if (pc !== 32 || inspectData !== 55) $fatal(1, "bad loop result");
    inspectWord = 1;
    #1;
    if (inspectData !== 55) $fatal(1, "load/store failed");
    $display("PASS: PC=32, RAM[0]=RAM[1]=55");
    $finish;
  end
endmodule
