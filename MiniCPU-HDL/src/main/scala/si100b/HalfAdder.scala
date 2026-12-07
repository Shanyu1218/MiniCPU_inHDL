package si100b

import spinal.core._

class HalfAdder extends Component {
  val io = new Bundle {
    val a = in Bool()
    val b = in Bool()
    val sum = out Bool()
    val carry = out Bool()
  }

  io.sum := io.a ^ io.b
  io.carry := io.a & io.b
}

object GenerateHalfAdder {
  def main(args: Array[String]): Unit = {
    SpinalConfig(targetDirectory = "generated").generateVerilog(new HalfAdder)
  }
}
