/* Auto-generated constrained-random RV32I program */
/* Seed: 101, Instructions: 200 */
.section .text.init
.globl _start
_start:
    /* Setup stack and data base pointers */
    lui   sp, 0x10008
    addi  sp, sp, 0
    lui   s0, 0x10000
    addi  s0, s0, 0
    /* Initialize general purpose registers */
    addi  x1, x0, -453
    addi  x3, x0, 890
    addi  x4, x0, 1778
    addi  x5, x0, -1651
    addi  x6, x0, -291
    addi  x7, x0, -232
    addi  x9, x0, 315
    addi  x10, x0, 1928
    addi  x11, x0, -309
    addi  x12, x0, 647
    addi  x13, x0, 1539
    addi  x14, x0, -1472
    addi  x15, x0, 42
    addi  x16, x0, -465
    addi  x17, x0, -729
    addi  x18, x0, -1321
    addi  x19, x0, 1599
    addi  x20, x0, 954
    addi  x21, x0, -479
    addi  x22, x0, 1816
    addi  x23, x0, 622
    addi  x24, x0, -92
    addi  x25, x0, 1260
    addi  x26, x0, 1411
    addi  x27, x0, -342
    addi  x28, x0, -1533
    addi  x29, x0, 1475
    addi  x30, x0, 1783
    addi  x31, x0, 444
    sltu   x22, x21, x17
    srl    x3, x5, x26
    slt    x4, x22, x1
    xor    x19, x5, x2
    ori    x13, x3, 1844
    slt    x10, x11, x0
    bltu   x22, x28, fwd_lbl_1
    addi  x1, x1, 1
fwd_lbl_1:
    lh     x22, 940(s0)
    addi  x22, x22, 1
    lh     x3, 912(s0)
    beq    x3, x22, fwd_lbl_2
    addi  x1, x1, 1
fwd_lbl_2:
    sltiu  x3, x10, -787
    sub    x17, x22, x15
    and    x1, x0, x25
    bltu   x2, x21, fwd_lbl_3
    addi  x1, x1, 1
fwd_lbl_3:
    or     x18, x1, x20
    xor    x12, x23, x25
    xori   x17, x3, -278
    sll    x4, x18, x1
    sltiu  x17, x13, -1004
    slti   x22, x19, 45
    sra    x10, x2, x15
    sra    x15, x3, x17
    addi   x25, x10, -1571
    xor    x25, x9, x31
    sb     x7, 544(s0)
    srli   x11, x4, 9
    andi   x9, x0, -95
    slt    x4, x14, x12
    xori   x15, x25, -1739
    bgeu   x14, x6, fwd_lbl_4
    addi  x1, x1, 1
fwd_lbl_4:
    sltiu  x29, x8, 1892
    beq    x28, x5, fwd_lbl_5
    addi  x1, x1, 1
fwd_lbl_5:
    bne    x3, x7, fwd_lbl_6
    addi  x1, x1, 1
fwd_lbl_6:
    sub    x10, x18, x15
    slt    x13, x9, x21
    slli   x29, x15, 30
    sltu   x6, x31, x28
    slti   x25, x29, -485
    xor    x17, x29, x2
    sh     x16, 756(s0)
    lh     x22, 184(s0)
    addi  x22, x22, 1
    slli   x2, x22, 3
    sra    x13, x6, x11
    srli   x9, x23, 13
    slli   x5, x22, 31
    slt    x2, x22, x6
    lb     x21, 584(s0)
    sra    x8, x9, x28
    lw     x18, 984(s0)
    addi  x18, x18, 1
    sltiu  x27, x8, -700
    sb     x26, 852(s0)
    sw     x10, 208(s0)
    slt    x5, x18, x15
    andi   x7, x8, -1630
    andi   x20, x9, 1902
    ori    x6, x27, 2040
    ori    x12, x4, 6
    sll    x2, x7, x17
    and    x24, x26, x15
    ori    x25, x24, 691
    srl    x11, x14, x19
    srl    x26, x2, x9
    sw     x16, 892(s0)
    sltu   x7, x8, x6
    srl    x29, x0, x19
    sltu   x24, x7, x3
    bltu   x5, x11, fwd_lbl_7
    addi  x1, x1, 1
fwd_lbl_7:
    xor    x26, x0, x11
    bgeu   x12, x30, fwd_lbl_8
    addi  x1, x1, 1
fwd_lbl_8:
    sltiu  x6, x26, 2014
    xori   x10, x28, 578
    sll    x23, x2, x22
    sltiu  x12, x20, -1482
    sra    x13, x19, x14
    slt    x7, x10, x18
    sub    x29, x9, x22
    ori    x20, x7, 517
    sltiu  x24, x13, 1359
    xori   x14, x3, -1855
    or     x8, x21, x10
    xor    x3, x19, x17
    or     x8, x20, x0
    sub    x15, x21, x6
    slli   x23, x21, 26
    xor    x18, x15, x4
    xori   x16, x8, -1146
    slt    x19, x18, x12
    lw     x29, 948(s0)
    addi  x29, x29, 1
    and    x3, x12, x17
    and    x12, x3, x25
    slt    x24, x16, x13
    srl    x5, x27, x11
    sltu   x11, x5, x6
    srai   x21, x29, 10
    srai   x15, x12, 11
    or     x23, x14, x3
    addi   x5, x19, -379
    sub    x2, x13, x15
    andi   x31, x23, -1514
    add    x20, x2, x11
    beq    x2, x7, fwd_lbl_9
    addi  x1, x1, 1
fwd_lbl_9:
    sh     x3, 808(s0)
    ori    x21, x7, 2019
    andi   x25, x20, 648
    lhu    x19, 484(s0)
    addi  x19, x19, 1
    slti   x22, x2, -178
    and    x15, x30, x20
    andi   x26, x29, 249
    or     x14, x22, x13
    addi   x31, x14, -571
    sltu   x17, x31, x31
    sll    x9, x15, x2
    sll    x30, x13, x27
    ori    x15, x14, 246
    srl    x26, x18, x4
    ori    x19, x0, -561
    beq    x23, x16, fwd_lbl_10
    addi  x1, x1, 1
fwd_lbl_10:
    lw     x8, 1008(s0)
    ori    x7, x17, 1296
    sltiu  x23, x11, 1314
    bne    x23, x24, fwd_lbl_11
    addi  x1, x1, 1
fwd_lbl_11:
    andi   x1, x17, 1494
    sltiu  x23, x31, -584
    lhu    x5, 248(s0)
    bgeu   x26, x30, fwd_lbl_12
    addi  x1, x1, 1
fwd_lbl_12:
    bltu   x7, x2, fwd_lbl_13
    addi  x1, x1, 1
fwd_lbl_13:
    sltiu  x20, x23, 1681
    sll    x15, x23, x29
    lh     x14, 768(s0)
    addi  x14, x14, 1
    srl    x16, x20, x30
    srai   x13, x5, 7
    or     x16, x14, x20
    lw     x8, 452(s0)
    bltu   x16, x28, fwd_lbl_14
    addi  x1, x1, 1
fwd_lbl_14:
    and    x19, x8, x2
    andi   x27, x26, 1872
    ori    x20, x2, -360
    bgeu   x10, x19, fwd_lbl_15
    addi  x1, x1, 1
fwd_lbl_15:
    slti   x14, x14, -616
    sra    x31, x14, x9
    sltiu  x29, x19, -682
    slti   x12, x17, 1942
    xori   x31, x30, -467
    andi   x15, x5, -1971
    bgeu   x28, x21, fwd_lbl_16
    addi  x1, x1, 1
fwd_lbl_16:
    slti   x1, x12, -185
    or     x7, x31, x14
    slti   x17, x22, 1864
    sw     x8, 328(s0)
    slt    x12, x20, x23
    blt    x8, x14, fwd_lbl_17
    addi  x1, x1, 1
fwd_lbl_17:
    slli   x1, x15, 30
    blt    x24, x27, fwd_lbl_18
    addi  x1, x1, 1
fwd_lbl_18:
    srli   x30, x28, 6
    sll    x30, x7, x11
    slli   x9, x30, 6
    andi   x24, x1, 1280
    lh     x3, 132(s0)
    sw     x21, 200(s0)
    slli   x6, x5, 15
    lbu    x23, 36(s0)
    addi  x23, x23, 1
    srai   x21, x24, 18
    sub    x25, x14, x6
    sltiu  x9, x6, -904
    sra    x1, x24, x7
    slli   x22, x23, 30
    xor    x30, x22, x25
    sltiu  x21, x30, -1543
    slli   x26, x9, 15
    slt    x20, x22, x22
    lhu    x11, 228(s0)
    srai   x14, x21, 20
    xor    x15, x8, x7
    xor    x18, x19, x9
    andi   x28, x5, -1470
    or     x12, x11, x11
    sub    x22, x25, x12
    andi   x23, x15, 48
    or     x27, x28, x19
    slli   x29, x28, 3
    slt    x11, x25, x3
    bge    x21, x17, fwd_lbl_19
    addi  x1, x1, 1
fwd_lbl_19:
    srli   x17, x7, 21
    sub    x8, x11, x18
    srai   x31, x27, 22
    sb     x23, 500(s0)
    slli   x16, x2, 31
    blt    x27, x7, fwd_lbl_20
    addi  x1, x1, 1
fwd_lbl_20:
    srl    x6, x11, x16
    slli   x22, x3, 5
    sw     x12, 480(s0)
    srai   x3, x21, 2
    sra    x23, x21, x5
    bge    x17, x22, fwd_lbl_21
    addi  x1, x1, 1
fwd_lbl_21:
    sh     x1, 220(s0)
    and    x7, x0, x13
    slti   x22, x3, -53
    beq    x28, x5, fwd_lbl_22
    addi  x1, x1, 1
fwd_lbl_22:
    sll    x31, x9, x10
    lbu    x20, 812(s0)
    /* Program completion marker */
    li    t0, 0x10008000
    li    t1, 0x1
    sw    t1, 0(t0)
loop_end:
    j     loop_end
