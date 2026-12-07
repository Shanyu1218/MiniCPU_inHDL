import unittest
from pathlib import Path

from assembler import assemble


class AssemblerTests(unittest.TestCase):
    def test_sum_program_matches_known_machine_code(self):
        source = Path(__file__).with_name("programs").joinpath("sum.s").read_text()
        expected = [0x00A00093, 0x00000113, 0x00110133, 0xFFF08093,
                    0xFE009CE3, 0x00202023, 0x00002183, 0x00302223, 0x00000063]
        self.assertEqual(assemble(source), expected)

    def test_sub_and_signed_offsets(self):
        self.assertEqual(assemble("sub x3,x1,x2\nlw x3,-4(x1)\nsw x2,-4(x1)"),
                         [0x402081B3, 0xFFC0A183, 0xFE20AE23])

    def test_forward_and_backward_labels(self):
        self.assertEqual(assemble("top: beq x0,x0,end\naddi x0,x0,0\nend: bne x1,x0,top"),
                         [0x00000463, 0x00000013, 0xFE009CE3])

    def test_invalid_inputs(self):
        for source in ["x: add x0,x0,x0\nx:", "addi x32,x0,0", "addi x1,x0,2048",
                       "lw x1,0x1000(x2)", "beq x0,x0,2", "bne x1,x2,missing",
                       "add x1,x2", "sw x1,0", "mul x1,x2,x3"]:
            with self.subTest(source=source), self.assertRaises(ValueError):
                assemble(source)


if __name__ == "__main__":
    unittest.main()
