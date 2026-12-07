# Add 10 through 1, store the sum, then copy it through a load.
    addi x1, x0, 10
    addi x2, x0, 0
loop:
    add  x2, x2, x1
    addi x1, x1, -1
    bne  x1, x0, loop
    sw   x2, 0(x0)
    lw   x3, 0(x0)
    sw   x3, 4(x0)
done:
    beq  x0, x0, done
