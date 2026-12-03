/* Auto-generated constrained-random RV32I program */
/* Seed: 102, Instructions: 200 */
.section .text.init
.globl _start
_start:
    /* Setup stack and data base pointers */
    lui   sp, 0x10008
    addi  sp, sp, 0
    lui   s0, 0x10000
    addi  s0, s0, 0
    /* Initialize general purpose registers */
    addi  x1, x0, -835
    addi  x3, x0, 886
    addi  x4, x0, -658
    addi  x5, x0, -554
    addi  x6, x0, 1100
    addi  x7, x0, 350
    addi  x9, x0, 1467
    addi  x10, x0, -1694
    addi  x11, x0, -530
    addi  x12, x0, 1041
    addi  x13, x0, 1568
    addi  x14, x0, -190
    addi  x15, x0, -1000
    addi  x16, x0, -1353
    addi  x17, x0, -1615
    addi  x18, x0, -543
    addi  x19, x0, 1570
    addi  x20, x0, -230
    addi  x21, x0, -858
    addi  x22, x0, 1972
    addi  x23, x0, 1327
    addi  x24, x0, 1873
    addi  x25, x0, -1487
    addi  x26, x0, -30
    addi  x27, x0, -1295
    addi  x28, x0, 679
    addi  x29, x0, 1044
    addi  x30, x0, -455
    addi  x31, x0, 1453
    sh     x13, 340(s0)
    xor    x14, x3, x28
    blt    x20, x30, fwd_lbl_1
    addi  x1, x1, 1
fwd_lbl_1:
    srai   x22, x13, 25
    sltu   x30, x22, x10
    srai   x2, x25, 7
    bne    x19, x4, fwd_lbl_2
    addi  x1, x1, 1
fwd_lbl_2:
    lb     x22, 520(s0)
    or     x22, x22, x14
    srli   x18, x30, 0
    and    x4, x30, x9
    xor    x24, x18, x26
    lw     x15, 412(s0)
    addi  x15, x15, 1
    lh     x9, 424(s0)
    addi  x9, x9, 1
    srl    x22, x30, x8
    or     x6, x9, x15
    lw     x27, 972(s0)
    addi  x27, x27, 1
    ori    x28, x15, -504
    ori    x15, x25, 1901
    lb     x30, 272(s0)
    addi   x9, x17, -812
    bne    x4, x5, fwd_lbl_3
    addi  x1, x1, 1
fwd_lbl_3:
    lhu    x17, 60(s0)
    slti   x9, x28, -540
    beq    x6, x7, fwd_lbl_4
    addi  x1, x1, 1
fwd_lbl_4:
    sw     x11, 312(s0)
    bgeu   x26, x8, fwd_lbl_5
    addi  x1, x1, 1
fwd_lbl_5:
    sh     x15, 532(s0)
    srl    x4, x2, x21
    sub    x20, x3, x29
    bge    x1, x7, fwd_lbl_6
    addi  x1, x1, 1
fwd_lbl_6:
    lw     x30, 44(s0)
    sb     x24, 916(s0)
    bgeu   x14, x16, fwd_lbl_7
    addi  x1, x1, 1
fwd_lbl_7:
    or     x28, x7, x12
    slt    x28, x20, x18
    sb     x11, 48(s0)
    slti   x27, x4, -367
    bge    x15, x10, fwd_lbl_8
    addi  x1, x1, 1
fwd_lbl_8:
    lb     x29, 44(s0)
    addi  x29, x29, 1
    sll    x14, x6, x25
    bge    x5, x31, fwd_lbl_9
    addi  x1, x1, 1
fwd_lbl_9:
    addi   x29, x28, 362
    sra    x17, x2, x11
    srl    x11, x17, x9
    srai   x10, x11, 2
    bge    x2, x1, fwd_lbl_10
    addi  x1, x1, 1
fwd_lbl_10:
    lhu    x10, 752(s0)
    xor    x12, x12, x10
    lhu    x6, 780(s0)
    and    x10, x23, x25
    srai   x27, x0, 20
    sw     x12, 72(s0)
    sw     x10, 936(s0)
    and    x19, x31, x23
    ori    x7, x10, 1357
    bne    x11, x29, fwd_lbl_11
    addi  x1, x1, 1
fwd_lbl_11:
    slt    x11, x19, x8
    sub    x2, x19, x24
    slt    x20, x11, x15
    lb     x16, 472(s0)
    sltu   x27, x5, x25
    slti   x28, x27, 249
    bne    x27, x2, fwd_lbl_12
    addi  x1, x1, 1
fwd_lbl_12:
    srl    x11, x27, x1
    or     x31, x11, x28
    ori    x12, x7, 1873
    bge    x28, x7, fwd_lbl_13
    addi  x1, x1, 1
fwd_lbl_13:
    srl    x4, x13, x6
    srli   x26, x24, 4
    sub    x25, x31, x12
    slli   x30, x31, 30
    slti   x19, x31, -1934
    sw     x13, 480(s0)
    sra    x3, x8, x1
    or     x22, x21, x11
    slti   x21, x31, 261
    sb     x25, 8(s0)
    slt    x1, x6, x25
    slli   x22, x3, 15
    or     x21, x3, x16
    and    x1, x21, x25
    lw     x8, 240(s0)
    addi  x8, x8, 1
    sb     x28, 384(s0)
    lhu    x12, 528(s0)
    sltu   x24, x8, x21
    addi   x17, x24, 1662
    xori   x26, x7, -62
    sra    x24, x17, x14
    sra    x15, x26, x13
    xori   x12, x4, 734
    sw     x17, 512(s0)
    slt    x9, x17, x20
    bne    x22, x20, fwd_lbl_14
    addi  x1, x1, 1
fwd_lbl_14:
    slli   x2, x23, 0
    lh     x21, 888(s0)
    blt    x10, x7, fwd_lbl_15
    addi  x1, x1, 1
fwd_lbl_15:
    beq    x31, x24, fwd_lbl_16
    addi  x1, x1, 1
fwd_lbl_16:
    sltiu  x13, x24, 701
    sltu   x9, x2, x12
    beq    x12, x23, fwd_lbl_17
    addi  x1, x1, 1
fwd_lbl_17:
    sltiu  x15, x2, 1521
    bgeu   x14, x24, fwd_lbl_18
    addi  x1, x1, 1
fwd_lbl_18:
    lhu    x12, 172(s0)
    sb     x23, 16(s0)
    slti   x26, x18, -614
    slt    x27, x15, x14
    bne    x28, x17, fwd_lbl_19
    addi  x1, x1, 1
fwd_lbl_19:
    srli   x5, x0, 8
    beq    x15, x19, fwd_lbl_20
    addi  x1, x1, 1
fwd_lbl_20:
    addi   x6, x29, -922
    ori    x13, x25, -1927
    slt    x16, x13, x26
    lw     x27, 432(s0)
    and    x19, x27, x8
    lbu    x7, 320(s0)
    addi  x7, x7, 1
    sltu   x12, x7, x14
    and    x18, x12, x30
    srai   x29, x18, 4
    addi   x9, x3, 1054
    slti   x19, x7, -1725
    and    x23, x2, x25
    addi   x3, x9, -1530
    bge    x3, x3, fwd_lbl_21
    addi  x1, x1, 1
fwd_lbl_21:
    bgeu   x24, x25, fwd_lbl_22
    addi  x1, x1, 1
fwd_lbl_22:
    slti   x18, x6, 1601
    andi   x29, x18, -1527
    sltu   x19, x29, x2
    ori    x16, x19, 1518
    sll    x16, x16, x6
    slli   x30, x24, 3
    lhu    x9, 692(s0)
    srai   x3, x30, 10
    sltu   x4, x15, x3
    ori    x11, x3, -1449
    slti   x29, x4, 415
    srl    x18, x25, x31
    xori   x17, x29, 515
    sh     x10, 612(s0)
    bgeu   x20, x23, fwd_lbl_23
    addi  x1, x1, 1
fwd_lbl_23:
    sra    x4, x17, x27
    lhu    x9, 744(s0)
    sw     x27, 772(s0)
    sll    x1, x1, x19
    slti   x1, x1, -2006
    addi   x23, x2, -1488
    ori    x29, x7, 468
    xori   x1, x13, -773
    ori    x16, x1, -650
    xor    x13, x23, x10
    sh     x4, 368(s0)
    ori    x4, x13, 1187
    bge    x31, x24, fwd_lbl_24
    addi  x1, x1, 1
fwd_lbl_24:
    sltiu  x10, x1, 1171
    beq    x12, x15, fwd_lbl_25
    addi  x1, x1, 1
fwd_lbl_25:
    slt    x21, x14, x12
    blt    x5, x6, fwd_lbl_26
    addi  x1, x1, 1
fwd_lbl_26:
    blt    x26, x31, fwd_lbl_27
    addi  x1, x1, 1
fwd_lbl_27:
    blt    x11, x12, fwd_lbl_28
    addi  x1, x1, 1
fwd_lbl_28:
    bgeu   x6, x16, fwd_lbl_29
    addi  x1, x1, 1
fwd_lbl_29:
    sltiu  x9, x16, -1890
    slti   x15, x9, -664
    srli   x7, x16, 6
    lw     x19, 144(s0)
    xor    x11, x7, x21
    bltu   x29, x1, fwd_lbl_30
    addi  x1, x1, 1
fwd_lbl_30:
    lw     x15, 876(s0)
    addi  x15, x15, 1
    sub    x17, x7, x18
    srl    x26, x6, x17
    blt    x6, x29, fwd_lbl_31
    addi  x1, x1, 1
fwd_lbl_31:
    sltu   x17, x26, x0
    sltiu  x15, x15, 1091
    addi   x3, x17, 1070
    beq    x20, x25, fwd_lbl_32
    addi  x1, x1, 1
fwd_lbl_32:
    ori    x29, x1, -1086
    blt    x25, x7, fwd_lbl_33
    addi  x1, x1, 1
fwd_lbl_33:
    xori   x14, x5, 1293
    blt    x31, x11, fwd_lbl_34
    addi  x1, x1, 1
fwd_lbl_34:
    srli   x26, x28, 16
    addi   x24, x6, -1441
    srl    x25, x14, x11
    lhu    x21, 320(s0)
    addi   x30, x15, 2047
    sra    x20, x7, x14
    xori   x3, x22, 917
    srl    x1, x21, x21
    andi   x15, x1, -988
    sra    x17, x3, x31
    beq    x21, x1, fwd_lbl_35
    addi  x1, x1, 1
fwd_lbl_35:
    sb     x21, 952(s0)
    add    x23, x27, x1
    srli   x18, x25, 4
    add    x14, x17, x28
    srl    x15, x6, x8
    addi   x24, x4, 1236
    lb     x13, 872(s0)
    sltu   x20, x4, x10
    sb     x8, 252(s0)
    add    x1, x15, x4
    ori    x20, x8, -1983
    /* Program completion marker */
    li    t0, 0x10008000
    li    t1, 0x1
    sw    t1, 0(t0)
loop_end:
    j     loop_end
