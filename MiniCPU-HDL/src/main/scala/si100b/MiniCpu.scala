package si100b

import spinal.core._

/** Byte-addressed RV32 subset with a program ROM and 64 words of data RAM. */
class MiniCpu(program: Seq[BigInt]) extends Component {
  require(program.nonEmpty && program.length < 1024)
  val io = new Bundle {
    val pc = out UInt(32 bits)
    val fault = out Bool()
    val inspectWord = in UInt(6 bits)
    val inspectData = out Bits(32 bits)
  }

  val pc = Reg(UInt(32 bits)) init 0
  val rom = Vec(program.map(word => B(word, 32 bits)) :+ B(0, 32 bits))
  val inst = rom(pc(log2Up(rom.length) + 1 downto 2))
  val rs1 = inst(19 downto 15).asUInt
  val rs2 = inst(24 downto 20).asUInt
  val rd = inst(11 downto 7).asUInt
  val regs = Vec(Reg(UInt(32 bits)) init 0, 32)
  val a = regs(rs1)
  val b = regs(rs2)
  val immI = inst(31 downto 20).asSInt.resize(32).asUInt
  val immS = (inst(31 downto 25) ## inst(11 downto 7)).asSInt.resize(32).asUInt
  val immB = (inst(31) ## inst(7) ## inst(30 downto 25) ## inst(11 downto 8) ## False).asSInt.resize(32).asUInt

  val funct3 = inst(14 downto 12)
  val funct7 = inst(31 downto 25)
  val opcode = inst(6 downto 0)
  val addi = opcode === 0x13 && funct3 === 0
  val add = opcode === 0x33 && funct3 === 0 && funct7 === 0
  val sub = opcode === 0x33 && funct3 === 0 && funct7 === 0x20
  val lw = opcode === 3 && funct3 === 2
  val sw = opcode === 0x23 && funct3 === 2
  val beq = opcode === 0x63 && funct3 === 0
  val bne = opcode === 0x63 && funct3 === 1
  val takeBranch = (beq && a === b) || (bne && a =/= b)
  val nextPc = Mux(takeBranch, pc + immB, pc + 4)

  val operand = Mux(sw, immS, Mux(addi || lw, immI, b))
  val result = Mux(sub, a - operand, a + operand)
  val ram = Mem(Bits(32 bits), 64)
  val wordIndex = result(7 downto 2)
  val writeBack = Mux(lw, ram.readAsync(wordIndex).asUInt, result)
  val badAddress = (lw || sw) && (result >= 256 || result(1 downto 0) =/= 0)
  val known = addi || add || sub || lw || sw || beq || bne
  val fault = pc >= program.length * 4 || pc(1 downto 0) =/= 0 || !known || badAddress ||
    (takeBranch && nextPc(1 downto 0) =/= 0)
  when(!fault && !ClockDomain.current.isResetActive) {
    pc := nextPc
    when((addi || add || sub || lw) && rd =/= 0) { regs(rd) := writeBack }
    when(sw) { ram.write(wordIndex, b.asBits) }
  }
  io.pc := pc
  io.fault := fault
  io.inspectData := ram.readAsync(io.inspectWord)
}

object GenerateMiniCpu extends App {
  require(args.length <= 2, "usage: GenerateMiniCpu [program.hex] [output-directory]")
  val path = args.headOption.getOrElse("programs/sum.hex")
  val program = scala.util.Using.resource(scala.io.Source.fromFile(path)) { source =>
    source.getLines().map(_.trim).filter(_.nonEmpty).map { word =>
      require(word.matches("[0-9a-fA-F]{8}"), s"Invalid machine word: $word")
      BigInt(word, 16)
    }.toVector
  }
  SpinalConfig(targetDirectory = args.lift(1).getOrElse("generated")).generateVerilog(new MiniCpu(program))
}
