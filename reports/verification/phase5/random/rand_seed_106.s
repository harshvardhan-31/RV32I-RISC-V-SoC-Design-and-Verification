/* Auto-generated constrained-random RV32I program */
/* Seed: 106, Instructions: 200 */
.section .text.init
.globl _start
_start:
    /* Setup stack and data base pointers */
    lui   sp, 0x10008
    addi  sp, sp, 0
    lui   s0, 0x10000
    addi  s0, s0, 0
    /* Initialize general purpose registers */
    addi  x1, x0, 1877
    addi  x3, x0, -1911
    addi  x4, x0, 1852
    addi  x5, x0, -1584
    addi  x6, x0, 75
    addi  x7, x0, -1525
    addi  x9, x0, -511
    addi  x10, x0, 1999
    addi  x11, x0, 933
    addi  x12, x0, 1529
    addi  x13, x0, 1645
    addi  x14, x0, 269
    addi  x15, x0, -223
    addi  x16, x0, 1786
    addi  x17, x0, 230
    addi  x18, x0, 1916
    addi  x19, x0, -923
    addi  x20, x0, -563
    addi  x21, x0, 203
    addi  x22, x0, 940
    addi  x23, x0, 1972
    addi  x24, x0, 831
    addi  x25, x0, -1438
    addi  x26, x0, 311
    addi  x27, x0, 809
    addi  x28, x0, 662
    addi  x29, x0, -584
    addi  x30, x0, -902
    addi  x31, x0, 1502
    sll    x4, x3, x23
    slti   x16, x28, 1431
    sra    x7, x9, x15
    slt    x7, x8, x20
    sll    x18, x7, x24
    slt    x12, x24, x24
    bne    x10, x2, fwd_lbl_1
    addi  x1, x1, 1
fwd_lbl_1:
    sb     x30, 192(s0)
    srai   x30, x0, 13
    bge    x7, x23, fwd_lbl_2
    addi  x1, x1, 1
fwd_lbl_2:
    and    x21, x7, x4
    slti   x30, x6, 666
    lw     x10, 412(s0)
    addi  x10, x10, 1
    sra    x7, x18, x10
    slt    x6, x7, x21
    sh     x2, 68(s0)
    slt    x12, x26, x3
    sra    x8, x20, x22
    srl    x11, x25, x3
    bne    x30, x26, fwd_lbl_3
    addi  x1, x1, 1
fwd_lbl_3:
    xor    x25, x12, x21
    sh     x9, 328(s0)
    sra    x15, x12, x9
    andi   x19, x15, 1621
    sltiu  x13, x11, -285
    beq    x16, x26, fwd_lbl_4
    addi  x1, x1, 1
fwd_lbl_4:
    sra    x30, x11, x3
    lhu    x30, 824(s0)
    slti   x25, x14, -457
    addi   x5, x11, 866
    addi   x2, x14, -1107
    slti   x13, x2, -1862
    sra    x20, x30, x21
    sub    x20, x25, x31
    ori    x15, x9, -600
    sltiu  x18, x22, 1979
    sub    x24, x15, x31
    or     x29, x19, x9
    andi   x17, x29, 1327
    sub    x29, x22, x12
    sra    x28, x24, x5
    xori   x31, x31, 469
    slt    x2, x31, x7
    bne    x28, x21, fwd_lbl_5
    addi  x1, x1, 1
fwd_lbl_5:
    xori   x6, x28, 448
    ori    x26, x29, -62
    srai   x18, x2, 15
    and    x13, x28, x10
    slti   x17, x6, 850
    slt    x3, x28, x28
    lw     x24, 716(s0)
    addi  x24, x24, 1
    sb     x14, 556(s0)
    sltiu  x30, x28, 1405
    or     x14, x4, x10
    or     x23, x0, x15
    sub    x16, x23, x12
    lb     x3, 384(s0)
    or     x29, x14, x4
    sh     x31, 668(s0)
    lb     x17, 124(s0)
    addi   x19, x3, -21
    slti   x7, x17, -212
    sh     x2, 72(s0)
    and    x5, x19, x14
    ori    x24, x29, -1379
    xori   x17, x20, 1357
    sh     x25, 896(s0)
    bne    x15, x30, fwd_lbl_6
    addi  x1, x1, 1
fwd_lbl_6:
    andi   x9, x8, 692
    sll    x18, x4, x17
    slt    x4, x9, x5
    sub    x8, x4, x1
    slli   x1, x4, 24
    lbu    x23, 976(s0)
    sra    x25, x8, x29
    sub    x3, x2, x23
    slt    x29, x9, x3
    add    x5, x25, x3
    sltiu  x29, x25, 532
    sll    x15, x19, x25
    slt    x7, x22, x13
    bltu   x7, x28, fwd_lbl_7
    addi  x1, x1, 1
fwd_lbl_7:
    slt    x8, x29, x4
    xori   x31, x27, 1846
    addi   x13, x31, 869
    and    x22, x15, x2
    sltu   x26, x14, x4
    srl    x20, x20, x28
    and    x23, x6, x17
    sra    x31, x9, x11
    srli   x30, x31, 6
    beq    x3, x22, fwd_lbl_8
    addi  x1, x1, 1
fwd_lbl_8:
    slli   x28, x26, 24
    sub    x20, x31, x14
    ori    x18, x23, 453
    sll    x20, x19, x4
    and    x22, x6, x30
    slli   x3, x5, 12
    xori   x30, x20, 679
    srli   x24, x20, 14
    slti   x21, x11, -133
    blt    x9, x23, fwd_lbl_9
    addi  x1, x1, 1
fwd_lbl_9:
    blt    x6, x11, fwd_lbl_10
    addi  x1, x1, 1
fwd_lbl_10:
    and    x13, x19, x3
    srai   x27, x23, 8
    sw     x23, 212(s0)
    lw     x22, 228(s0)
    addi  x22, x22, 1
    srl    x24, x6, x20
    sub    x5, x3, x4
    slt    x25, x31, x23
    lw     x10, 1016(s0)
    addi  x10, x10, 1
    slti   x10, x5, 429
    srl    x24, x15, x8
    sltu   x15, x10, x30
    beq    x20, x22, fwd_lbl_11
    addi  x1, x1, 1
fwd_lbl_11:
    and    x9, x29, x14
    sltu   x14, x15, x31
    slli   x27, x9, 23
    slli   x30, x7, 4
    slt    x22, x9, x7
    sub    x10, x24, x27
    xor    x12, x4, x8
    beq    x30, x23, fwd_lbl_12
    addi  x1, x1, 1
fwd_lbl_12:
    bne    x29, x23, fwd_lbl_13
    addi  x1, x1, 1
fwd_lbl_13:
    beq    x27, x10, fwd_lbl_14
    addi  x1, x1, 1
fwd_lbl_14:
    and    x11, x27, x11
    sltu   x10, x30, x29
    slt    x23, x12, x14
    slti   x28, x10, 1722
    bge    x7, x28, fwd_lbl_15
    addi  x1, x1, 1
fwd_lbl_15:
    sltiu  x11, x26, -766
    sll    x3, x24, x15
    slt    x12, x28, x0
    sub    x21, x11, x1
    beq    x22, x12, fwd_lbl_16
    addi  x1, x1, 1
fwd_lbl_16:
    sltu   x13, x3, x0
    ori    x6, x25, 2034
    lw     x11, 432(s0)
    addi  x11, x11, 1
    addi   x14, x11, -1069
    srl    x31, x23, x9
    sra    x14, x5, x9
    blt    x9, x16, fwd_lbl_17
    addi  x1, x1, 1
fwd_lbl_17:
    sra    x15, x16, x21
    bne    x12, x8, fwd_lbl_18
    addi  x1, x1, 1
fwd_lbl_18:
    slli   x10, x25, 11
    lhu    x9, 504(s0)
    sb     x6, 476(s0)
    sb     x14, 328(s0)
    add    x2, x14, x18
    srai   x1, x10, 4
    slli   x6, x2, 27
    ori    x9, x9, 622
    add    x17, x21, x31
    sltiu  x23, x4, 238
    ori    x27, x26, 829
    sub    x21, x26, x6
    ori    x30, x2, -968
    beq    x6, x13, fwd_lbl_19
    addi  x1, x1, 1
fwd_lbl_19:
    bge    x17, x29, fwd_lbl_20
    addi  x1, x1, 1
fwd_lbl_20:
    beq    x0, x16, fwd_lbl_21
    addi  x1, x1, 1
fwd_lbl_21:
    and    x31, x23, x6
    sra    x15, x10, x9
    sltu   x26, x9, x10
    bne    x6, x31, fwd_lbl_22
    addi  x1, x1, 1
fwd_lbl_22:
    add    x26, x30, x14
    sb     x25, 748(s0)
    slt    x28, x7, x31
    ori    x16, x4, 1773
    slli   x12, x8, 2
    andi   x4, x31, 295
    andi   x30, x26, 376
    xori   x14, x1, -892
    add    x17, x0, x20
    sltu   x16, x7, x10
    sltiu  x2, x4, -285
    bge    x26, x14, fwd_lbl_23
    addi  x1, x1, 1
fwd_lbl_23:
    slt    x6, x16, x14
    srli   x24, x15, 23
    sh     x30, 192(s0)
    addi   x6, x17, 372
    and    x6, x31, x30
    andi   x9, x6, -1087
    xori   x1, x2, -2022
    sub    x13, x11, x19
    or     x27, x6, x14
    lh     x2, 700(s0)
    addi  x2, x2, 1
    sw     x27, 764(s0)
    xori   x9, x9, 776
    andi   x1, x27, 696
    srl    x3, x28, x17
    srai   x22, x3, 17
    xori   x3, x16, -368
    addi   x12, x3, -1135
    sltu   x23, x18, x0
    sra    x19, x30, x7
    sra    x1, x9, x31
    bgeu   x30, x24, fwd_lbl_24
    addi  x1, x1, 1
fwd_lbl_24:
    sra    x15, x22, x23
    slt    x7, x19, x22
    bgeu   x13, x14, fwd_lbl_25
    addi  x1, x1, 1
fwd_lbl_25:
    /* Program completion marker */
    li    t0, 0x10008000
    li    t1, 0x1
    sw    t1, 0(t0)
loop_end:
    j     loop_end
