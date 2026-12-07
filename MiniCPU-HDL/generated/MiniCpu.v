// Generator : SpinalHDL v1.12.3    git head : 591e64062329e5e2e2b81f4d52422948053edb97
// Component : MiniCpu

`timescale 1ns/1ps

module MiniCpu (
  output wire [31:0]   io_pc,
  output wire          io_fault,
  input  wire [5:0]    io_inspectWord,
  output wire [31:0]   io_inspectData,
  input  wire          reset,
  input  wire          clk
);

  wire       [31:0]   ram_spinal_port0;
  wire       [31:0]   ram_spinal_port2;
  reg        [31:0]   _zz_inst;
  wire       [3:0]    _zz_inst_1;
  reg        [31:0]   _zz_a;
  reg        [31:0]   _zz_b;
  wire       [31:0]   _zz_immI;
  wire       [11:0]   _zz_immI_1;
  wire       [31:0]   _zz_immS;
  wire       [11:0]   _zz_immS_1;
  wire       [31:0]   _zz_immB;
  wire       [12:0]   _zz_immB_1;
  wire       [31:0]   _zz_nextPc;
  wire       [31:0]   _zz_nextPc_1;
  wire       [31:0]   _zz_result;
  wire       [31:0]   _zz_result_1;
  wire       [31:0]   _zz_ram_port;
  reg                 _zz_1;
  reg        [31:0]   pc;
  wire       [31:0]   rom_0;
  wire       [31:0]   rom_1;
  wire       [31:0]   rom_2;
  wire       [31:0]   rom_3;
  wire       [31:0]   rom_4;
  wire       [31:0]   rom_5;
  wire       [31:0]   rom_6;
  wire       [31:0]   rom_7;
  wire       [31:0]   rom_8;
  wire       [31:0]   rom_9;
  wire       [31:0]   inst;
  wire       [4:0]    rs1;
  wire       [4:0]    rs2;
  wire       [4:0]    rd;
  reg        [31:0]   regs_0;
  reg        [31:0]   regs_1;
  reg        [31:0]   regs_2;
  reg        [31:0]   regs_3;
  reg        [31:0]   regs_4;
  reg        [31:0]   regs_5;
  reg        [31:0]   regs_6;
  reg        [31:0]   regs_7;
  reg        [31:0]   regs_8;
  reg        [31:0]   regs_9;
  reg        [31:0]   regs_10;
  reg        [31:0]   regs_11;
  reg        [31:0]   regs_12;
  reg        [31:0]   regs_13;
  reg        [31:0]   regs_14;
  reg        [31:0]   regs_15;
  reg        [31:0]   regs_16;
  reg        [31:0]   regs_17;
  reg        [31:0]   regs_18;
  reg        [31:0]   regs_19;
  reg        [31:0]   regs_20;
  reg        [31:0]   regs_21;
  reg        [31:0]   regs_22;
  reg        [31:0]   regs_23;
  reg        [31:0]   regs_24;
  reg        [31:0]   regs_25;
  reg        [31:0]   regs_26;
  reg        [31:0]   regs_27;
  reg        [31:0]   regs_28;
  reg        [31:0]   regs_29;
  reg        [31:0]   regs_30;
  reg        [31:0]   regs_31;
  wire       [31:0]   a;
  wire       [31:0]   b;
  wire       [31:0]   immI;
  wire       [31:0]   immS;
  wire       [31:0]   immB;
  wire       [2:0]    funct3;
  wire       [6:0]    funct7;
  wire       [6:0]    opcode;
  wire                addi;
  wire                add;
  wire                sub;
  wire                lw;
  wire                sw;
  wire                beq;
  wire                bne;
  wire                takeBranch;
  wire       [31:0]   nextPc;
  wire       [31:0]   operand;
  wire       [31:0]   result;
  wire       [5:0]    wordIndex;
  wire       [31:0]   writeBack;
  wire                badAddress;
  wire                known;
  wire                fault;
  wire                when_MiniCpu_l50;
  wire                when_MiniCpu_l52;
  wire       [31:0]   _zz_3;
  (* ram_style = "distributed" *) reg [31:0] ram [0:63];

  assign _zz_immI_1 = inst[31 : 20];
  assign _zz_immI = {{20{_zz_immI_1[11]}}, _zz_immI_1};
  assign _zz_immS_1 = {inst[31 : 25],inst[11 : 7]};
  assign _zz_immS = {{20{_zz_immS_1[11]}}, _zz_immS_1};
  assign _zz_immB_1 = {{{{inst[31],inst[7]},inst[30 : 25]},inst[11 : 8]},1'b0};
  assign _zz_immB = {{19{_zz_immB_1[12]}}, _zz_immB_1};
  assign _zz_nextPc = (pc + immB);
  assign _zz_nextPc_1 = (pc + 32'h00000004);
  assign _zz_result = (a - operand);
  assign _zz_result_1 = (a + operand);
  assign _zz_ram_port = b;
  assign _zz_inst_1 = pc[5 : 2];
  assign ram_spinal_port0 = ram[wordIndex];
  always @(posedge clk) begin
    if(_zz_1) begin
      ram[wordIndex] <= _zz_ram_port;
    end
  end

  assign ram_spinal_port2 = ram[io_inspectWord];
  always @(*) begin
    case(_zz_inst_1)
      4'b0000 : _zz_inst = rom_0;
      4'b0001 : _zz_inst = rom_1;
      4'b0010 : _zz_inst = rom_2;
      4'b0011 : _zz_inst = rom_3;
      4'b0100 : _zz_inst = rom_4;
      4'b0101 : _zz_inst = rom_5;
      4'b0110 : _zz_inst = rom_6;
      4'b0111 : _zz_inst = rom_7;
      4'b1000 : _zz_inst = rom_8;
      default : _zz_inst = rom_9;
    endcase
  end

  always @(*) begin
    case(rs1)
      5'b00000 : _zz_a = regs_0;
      5'b00001 : _zz_a = regs_1;
      5'b00010 : _zz_a = regs_2;
      5'b00011 : _zz_a = regs_3;
      5'b00100 : _zz_a = regs_4;
      5'b00101 : _zz_a = regs_5;
      5'b00110 : _zz_a = regs_6;
      5'b00111 : _zz_a = regs_7;
      5'b01000 : _zz_a = regs_8;
      5'b01001 : _zz_a = regs_9;
      5'b01010 : _zz_a = regs_10;
      5'b01011 : _zz_a = regs_11;
      5'b01100 : _zz_a = regs_12;
      5'b01101 : _zz_a = regs_13;
      5'b01110 : _zz_a = regs_14;
      5'b01111 : _zz_a = regs_15;
      5'b10000 : _zz_a = regs_16;
      5'b10001 : _zz_a = regs_17;
      5'b10010 : _zz_a = regs_18;
      5'b10011 : _zz_a = regs_19;
      5'b10100 : _zz_a = regs_20;
      5'b10101 : _zz_a = regs_21;
      5'b10110 : _zz_a = regs_22;
      5'b10111 : _zz_a = regs_23;
      5'b11000 : _zz_a = regs_24;
      5'b11001 : _zz_a = regs_25;
      5'b11010 : _zz_a = regs_26;
      5'b11011 : _zz_a = regs_27;
      5'b11100 : _zz_a = regs_28;
      5'b11101 : _zz_a = regs_29;
      5'b11110 : _zz_a = regs_30;
      default : _zz_a = regs_31;
    endcase
  end

  always @(*) begin
    case(rs2)
      5'b00000 : _zz_b = regs_0;
      5'b00001 : _zz_b = regs_1;
      5'b00010 : _zz_b = regs_2;
      5'b00011 : _zz_b = regs_3;
      5'b00100 : _zz_b = regs_4;
      5'b00101 : _zz_b = regs_5;
      5'b00110 : _zz_b = regs_6;
      5'b00111 : _zz_b = regs_7;
      5'b01000 : _zz_b = regs_8;
      5'b01001 : _zz_b = regs_9;
      5'b01010 : _zz_b = regs_10;
      5'b01011 : _zz_b = regs_11;
      5'b01100 : _zz_b = regs_12;
      5'b01101 : _zz_b = regs_13;
      5'b01110 : _zz_b = regs_14;
      5'b01111 : _zz_b = regs_15;
      5'b10000 : _zz_b = regs_16;
      5'b10001 : _zz_b = regs_17;
      5'b10010 : _zz_b = regs_18;
      5'b10011 : _zz_b = regs_19;
      5'b10100 : _zz_b = regs_20;
      5'b10101 : _zz_b = regs_21;
      5'b10110 : _zz_b = regs_22;
      5'b10111 : _zz_b = regs_23;
      5'b11000 : _zz_b = regs_24;
      5'b11001 : _zz_b = regs_25;
      5'b11010 : _zz_b = regs_26;
      5'b11011 : _zz_b = regs_27;
      5'b11100 : _zz_b = regs_28;
      5'b11101 : _zz_b = regs_29;
      5'b11110 : _zz_b = regs_30;
      default : _zz_b = regs_31;
    endcase
  end

  always @(*) begin
    _zz_1 = 1'b0;
    if(when_MiniCpu_l50) begin
      if(sw) begin
        _zz_1 = 1'b1;
      end
    end
  end

  assign rom_0 = 32'h00a00093;
  assign rom_1 = 32'h00000113;
  assign rom_2 = 32'h00110133;
  assign rom_3 = 32'hfff08093;
  assign rom_4 = 32'hfe009ce3;
  assign rom_5 = 32'h00202023;
  assign rom_6 = 32'h00002183;
  assign rom_7 = 32'h00302223;
  assign rom_8 = 32'h00000063;
  assign rom_9 = 32'h0;
  assign inst = _zz_inst;
  assign rs1 = inst[19 : 15];
  assign rs2 = inst[24 : 20];
  assign rd = inst[11 : 7];
  assign a = _zz_a;
  assign b = _zz_b;
  assign immI = _zz_immI;
  assign immS = _zz_immS;
  assign immB = _zz_immB;
  assign funct3 = inst[14 : 12];
  assign funct7 = inst[31 : 25];
  assign opcode = inst[6 : 0];
  assign addi = ((opcode == 7'h13) && (funct3 == 3'b000));
  assign add = (((opcode == 7'h33) && (funct3 == 3'b000)) && (funct7 == 7'h0));
  assign sub = (((opcode == 7'h33) && (funct3 == 3'b000)) && (funct7 == 7'h20));
  assign lw = ((opcode == 7'h03) && (funct3 == 3'b010));
  assign sw = ((opcode == 7'h23) && (funct3 == 3'b010));
  assign beq = ((opcode == 7'h63) && (funct3 == 3'b000));
  assign bne = ((opcode == 7'h63) && (funct3 == 3'b001));
  assign takeBranch = ((beq && (a == b)) || (bne && (a != b)));
  assign nextPc = (takeBranch ? _zz_nextPc : _zz_nextPc_1);
  assign operand = (sw ? immS : ((addi || lw) ? immI : b));
  assign result = (sub ? _zz_result : _zz_result_1);
  assign wordIndex = result[7 : 2];
  assign writeBack = (lw ? ram_spinal_port0 : result);
  assign badAddress = ((lw || sw) && ((32'h00000100 <= result) || (result[1 : 0] != 2'b00)));
  assign known = ((((((addi || add) || sub) || lw) || sw) || beq) || bne);
  assign fault = (((((32'h00000024 <= pc) || (pc[1 : 0] != 2'b00)) || (! known)) || badAddress) || (takeBranch && (nextPc[1 : 0] != 2'b00)));
  assign when_MiniCpu_l50 = ((! fault) && (! reset));
  assign when_MiniCpu_l52 = ((((addi || add) || sub) || lw) && (rd != 5'h0));
  assign _zz_3 = ({31'd0,1'b1} <<< rd);
  assign io_pc = pc;
  assign io_fault = fault;
  assign io_inspectData = ram_spinal_port2;
  always @(posedge clk or posedge reset) begin
    if(reset) begin
      pc <= 32'h0;
      regs_0 <= 32'h0;
      regs_1 <= 32'h0;
      regs_2 <= 32'h0;
      regs_3 <= 32'h0;
      regs_4 <= 32'h0;
      regs_5 <= 32'h0;
      regs_6 <= 32'h0;
      regs_7 <= 32'h0;
      regs_8 <= 32'h0;
      regs_9 <= 32'h0;
      regs_10 <= 32'h0;
      regs_11 <= 32'h0;
      regs_12 <= 32'h0;
      regs_13 <= 32'h0;
      regs_14 <= 32'h0;
      regs_15 <= 32'h0;
      regs_16 <= 32'h0;
      regs_17 <= 32'h0;
      regs_18 <= 32'h0;
      regs_19 <= 32'h0;
      regs_20 <= 32'h0;
      regs_21 <= 32'h0;
      regs_22 <= 32'h0;
      regs_23 <= 32'h0;
      regs_24 <= 32'h0;
      regs_25 <= 32'h0;
      regs_26 <= 32'h0;
      regs_27 <= 32'h0;
      regs_28 <= 32'h0;
      regs_29 <= 32'h0;
      regs_30 <= 32'h0;
      regs_31 <= 32'h0;
    end else begin
      if(when_MiniCpu_l50) begin
        pc <= nextPc;
        if(when_MiniCpu_l52) begin
          if(_zz_3[0]) begin
            regs_0 <= writeBack;
          end
          if(_zz_3[1]) begin
            regs_1 <= writeBack;
          end
          if(_zz_3[2]) begin
            regs_2 <= writeBack;
          end
          if(_zz_3[3]) begin
            regs_3 <= writeBack;
          end
          if(_zz_3[4]) begin
            regs_4 <= writeBack;
          end
          if(_zz_3[5]) begin
            regs_5 <= writeBack;
          end
          if(_zz_3[6]) begin
            regs_6 <= writeBack;
          end
          if(_zz_3[7]) begin
            regs_7 <= writeBack;
          end
          if(_zz_3[8]) begin
            regs_8 <= writeBack;
          end
          if(_zz_3[9]) begin
            regs_9 <= writeBack;
          end
          if(_zz_3[10]) begin
            regs_10 <= writeBack;
          end
          if(_zz_3[11]) begin
            regs_11 <= writeBack;
          end
          if(_zz_3[12]) begin
            regs_12 <= writeBack;
          end
          if(_zz_3[13]) begin
            regs_13 <= writeBack;
          end
          if(_zz_3[14]) begin
            regs_14 <= writeBack;
          end
          if(_zz_3[15]) begin
            regs_15 <= writeBack;
          end
          if(_zz_3[16]) begin
            regs_16 <= writeBack;
          end
          if(_zz_3[17]) begin
            regs_17 <= writeBack;
          end
          if(_zz_3[18]) begin
            regs_18 <= writeBack;
          end
          if(_zz_3[19]) begin
            regs_19 <= writeBack;
          end
          if(_zz_3[20]) begin
            regs_20 <= writeBack;
          end
          if(_zz_3[21]) begin
            regs_21 <= writeBack;
          end
          if(_zz_3[22]) begin
            regs_22 <= writeBack;
          end
          if(_zz_3[23]) begin
            regs_23 <= writeBack;
          end
          if(_zz_3[24]) begin
            regs_24 <= writeBack;
          end
          if(_zz_3[25]) begin
            regs_25 <= writeBack;
          end
          if(_zz_3[26]) begin
            regs_26 <= writeBack;
          end
          if(_zz_3[27]) begin
            regs_27 <= writeBack;
          end
          if(_zz_3[28]) begin
            regs_28 <= writeBack;
          end
          if(_zz_3[29]) begin
            regs_29 <= writeBack;
          end
          if(_zz_3[30]) begin
            regs_30 <= writeBack;
          end
          if(_zz_3[31]) begin
            regs_31 <= writeBack;
          end
        end
      end
    end
  end


endmodule
