# All seven operations, writes to x0, signed and boundary addresses,
# forward branch (taken), backward branch (not taken), reset-safe stores.
    addi x0,x0,9
    addi x1,x0,-1
    addi x2,x0,252
    sub  x3,x0,x1
    sw   x3,0(x2)
    lw   x4,0(x2)
    beq  x3,x4,ok
    sw   x0,0(x2)
ok: add  x5,x3,x4
    sw   x5,-4(x2)
    bne  x5,x5,ok
    lw   x6,-4(x2)
    sw   x6,0(x0)
end: beq x0,x0,end
