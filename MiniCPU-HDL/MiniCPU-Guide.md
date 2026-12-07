# MiniCPU 运行与验收

本工程在 Windows 上使用 Python 3.8+、项目内的 setup.cmd 和 SpinalHDL。打开项目根目录中的 PowerShell。Python 命令可替换为本机解释器的完整路径。

## 生成演示电路

```powershell
python -m unittest -v test_assembler
python assembler.py programs/sum.s programs/sum.hex
.\setup.cmd "runMain si100b.GenerateMiniCpu"
```

默认输入是 programs/sum.hex。修改汇编后重新执行后两行。每条机器指令占一行八位十六进制数。自定义程序可以传入镜像路径和输出目录，见下方第二组命令。ROM 在生成电路时固定。

## 标准 RTL 仿真

在装有 Icarus Verilog (iverilog 和 vvp) 的环境执行。两个顶层同名的 CPU 应分别编译。

```powershell
iverilog -g2012 -s MiniCpu_tb -o target/sum.vvp generated/MiniCpu.v src/test/verilog/MiniCpu_tb.sv
vvp target/sum.vvp
python assembler.py programs/check.s programs/check.hex
.\setup.cmd "runMain si100b.GenerateMiniCpu programs/check.hex target/check"
iverilog -g2012 -s MiniCpu_check_tb -o target/check.vvp target/check/MiniCpu.v src/test/verilog/MiniCpu_check_tb.sv
vvp target/check.vvp
```

累加程序停在 PC=32，RAM 字节地址 0 和 4 均为 55。这里的“停”由循环跳到自身实现。第二组程序停在 PC=52，字节地址 0、248、252 分别为 2、2、1。检查端口使用字下标，因此分别选 0、62、63。

## 核心接口与演示

CPU 的 clk 为上升沿时钟，reset 高电平有效。io_pc 输出当前字节地址，io_fault 表示非法指令或地址故障，io_inspectWord 选择 RAM 字下标，io_inspectData 返回对应的 32 位数据。寄存器复位为零，RAM 初值未定义。

将 generated/MiniCpu.v 和 fpga/MiniCpuDemo.v 加入 FPGA 工程，选择 MiniCpuDemo 为顶层。这个封装针对 sum.s，完成时 done=1，leds=00110111。确定板型后，按实际晶振频率、引脚、复位和 LED 极性设置时序及引脚约束，然后综合、实现和上板。板卡运行结果与真实组内分工须在报告中补录。

## 汇编器

使用 x0 至 x31 寄存器、十进制或带 0x 前缀的整数、# 行注释和 label: 标签。支持 add、sub、addi、lw、sw、beq、bne。访存操作数为 offset(xN)。分支第三个操作数可为标签，也可为相对当前 PC 的字节偏移。程序最多 1023 条指令，数据 RAM 为 256 字节。课程正式指令表和 OJ 输入输出规范到手后需核对。

## 报告

report/MiniCPU.tex 为 LaTeX 源稿；在配置好 LaTeX 的环境可以执行 tectonic report/MiniCPU.tex。报告中区分了已经完成的检查和仍需实测的项目。
