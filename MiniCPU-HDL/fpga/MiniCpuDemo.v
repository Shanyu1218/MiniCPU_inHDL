// Board-independent demo wrapper. Map clk, active-high reset, and LEDs in the board constraints.
module MiniCpuDemo(input wire clk, input wire reset,
                   output wire [7:0] leds, output wire done, output wire fault);
  wire [31:0] pc, word;
  MiniCpu core(.clk(clk), .reset(reset), .io_pc(pc), .io_fault(fault),
               .io_inspectWord(6'd1), .io_inspectData(word));
  assign done = !reset && !fault && pc == 32'd32;
  assign leds = done ? word[7:0] : 8'b0;
endmodule
