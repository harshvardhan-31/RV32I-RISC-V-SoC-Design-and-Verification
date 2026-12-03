/* Auto-generated constrained-random RV32I program */
/* Seed: 109, Instructions: 200 */
.section .text.init
.globl _start
_start:
    /* Setup stack and data base pointers */
    lui   sp, 0x10008
    addi  sp, sp, 0
    lui   s0, 0x10000
    addi  s0, s0, 0
    /* Initialize general purpose registers */
    addi  x1, x0, 242
    addi  x3, x0, -172
    addi  x4, x0, 1714
    addi  x5, x0, 1638
    addi  x6, x0, -1575
    addi  x7, x0, -1217
    addi  x9, x0, -184
    addi  x10, x0, 2031
    addi  x11, x0, 399
    addi  x12, x0, -1408
    addi  x13, x0, -120
    addi  x14, x0, 1646
    addi  x15, x0, 206
    addi  x16, x0, 1458
    addi  x17, x0, -680
    addi  x18, x0, 476
    addi  x19, x0, 546
    addi  x20, x0, -1511
    addi  x21, x0, -629
    addi  x22, x0, -1977
    addi  x23, x0, 714
    addi  x24, x0, -387
    addi  x25, x0, -924
    addi  x26, x0, -575
    addi  x27, x0, 1270
    addi  x28, x0, 1602
    addi  x29, x0, -866
    addi  x30, x0, 1423
    addi  x31, x0, 926
    add    x13, x5, x30
    xor    x23, x13, x29
    andi   x22, x3, 136
    srli   x30, x1, 3
    xori   x12, x25, -185
    srli   x28, x26, 19
    andi   x11, x23, -1318
    sltiu  x19, x30, 862
    bne    x16, x27, fwd_lbl_1
    addi  x1, x1, 1
fwd_lbl_1:
    srli   x8, x6, 16
    lw     x3, 136(s0)
    sra    x23, x28, x6
    sw     x7, 812(s0)
    and    x4, x10, x7
    ori    x26, x21, -1884
    addi   x3, x23, -1578
    slt    x1, x14, x17
    xor    x9, x3, x20
    lw     x29, 1016(s0)
    lb     x21, 500(s0)
    addi  x21, x21, 1
    xor    x21, x10, x6
    add    x26, x3, x20
    addi   x21, x22, 569
    bltu   x0, x1, fwd_lbl_2
    addi  x1, x1, 1
fwd_lbl_2:
    or     x11, x22, x5
    sb     x3, 936(s0)
    or     x25, x11, x19
    beq    x22, x25, fwd_lbl_3
    addi  x1, x1, 1
fwd_lbl_3:
    beq    x3, x22, fwd_lbl_4
    addi  x1, x1, 1
fwd_lbl_4:
    and    x3, x26, x12
    slli   x1, x19, 18
    slli   x21, x25, 27
    srai   x23, x2, 13
    sh     x4, 884(s0)
    lhu    x9, 60(s0)
    slti   x19, x16, -1031
    sw     x6, 716(s0)
    beq    x17, x17, fwd_lbl_5
    addi  x1, x1, 1
fwd_lbl_5:
    sub    x1, x5, x22
    ori    x1, x6, -287
    blt    x4, x25, fwd_lbl_6
    addi  x1, x1, 1
fwd_lbl_6:
    slt    x25, x1, x5
    or     x24, x1, x22
    sb     x7, 508(s0)
    slli   x28, x1, 11
    srl    x13, x13, x24
    sll    x21, x1, x26
    sltu   x16, x16, x11
    or     x2, x13, x18
    or     x2, x21, x25
    beq    x21, x21, fwd_lbl_7
    addi  x1, x1, 1
fwd_lbl_7:
    bne    x4, x2, fwd_lbl_8
    addi  x1, x1, 1
fwd_lbl_8:
    ori    x29, x14, -194
    slt    x10, x21, x8
    srl    x29, x2, x11
    blt    x10, x18, fwd_lbl_9
    addi  x1, x1, 1
fwd_lbl_9:
    sra    x12, x29, x15
    lhu    x31, 292(s0)
    addi  x31, x31, 1
    xor    x20, x17, x14
    sub    x15, x23, x1
    beq    x21, x28, fwd_lbl_10
    addi  x1, x1, 1
fwd_lbl_10:
    lhu    x6, 968(s0)
    slt    x14, x8, x15
    sb     x12, 700(s0)
    sh     x21, 452(s0)
    or     x7, x28, x9
    bltu   x17, x9, fwd_lbl_11
    addi  x1, x1, 1
fwd_lbl_11:
    or     x26, x22, x25
    blt    x26, x8, fwd_lbl_12
    addi  x1, x1, 1
fwd_lbl_12:
    sltu   x3, x7, x6
    sw     x9, 160(s0)
    slti   x15, x17, -940
    beq    x10, x29, fwd_lbl_13
    addi  x1, x1, 1
fwd_lbl_13:
    sltu   x6, x7, x21
    beq    x15, x8, fwd_lbl_14
    addi  x1, x1, 1
fwd_lbl_14:
    xori   x12, x7, 122
    xor    x14, x20, x9
    bne    x26, x23, fwd_lbl_15
    addi  x1, x1, 1
fwd_lbl_15:
    bltu   x5, x2, fwd_lbl_16
    addi  x1, x1, 1
fwd_lbl_16:
    sltu   x21, x12, x4
    addi   x26, x28, 66
    xori   x16, x9, -387
    sw     x17, 16(s0)
    slt    x22, x16, x4
    sll    x10, x21, x11
    sll    x24, x29, x8
    slti   x24, x24, 43
    addi   x12, x24, -631
    blt    x17, x27, fwd_lbl_17
    addi  x1, x1, 1
fwd_lbl_17:
    sltiu  x21, x6, 158
    beq    x25, x13, fwd_lbl_18
    addi  x1, x1, 1
fwd_lbl_18:
    lh     x11, 772(s0)
    lbu    x30, 900(s0)
    addi   x23, x21, -242
    xor    x5, x31, x28
    slt    x8, x12, x31
    addi   x26, x30, 1294
    srl    x11, x5, x4
    sh     x3, 452(s0)
    xor    x10, x1, x24
    and    x23, x5, x22
    sll    x23, x10, x23
    slti   x19, x11, 1842
    xori   x5, x10, 1706
    ori    x17, x20, -969
    add    x16, x5, x30
    sll    x24, x3, x3
    addi   x14, x5, 1081
    bltu   x12, x10, fwd_lbl_19
    addi  x1, x1, 1
fwd_lbl_19:
    blt    x29, x12, fwd_lbl_20
    addi  x1, x1, 1
fwd_lbl_20:
    ori    x26, x5, 1377
    sra    x6, x10, x26
    lhu    x12, 1000(s0)
    addi  x12, x12, 1
    bltu   x10, x14, fwd_lbl_21
    addi  x1, x1, 1
fwd_lbl_21:
    srli   x7, x31, 19
    bne    x15, x7, fwd_lbl_22
    addi  x1, x1, 1
fwd_lbl_22:
    sw     x8, 96(s0)
    bge    x30, x15, fwd_lbl_23
    addi  x1, x1, 1
fwd_lbl_23:
    srl    x7, x12, x0
    sb     x5, 568(s0)
    srl    x25, x18, x8
    bltu   x1, x7, fwd_lbl_24
    addi  x1, x1, 1
fwd_lbl_24:
    sltu   x7, x31, x0
    andi   x1, x7, -1533
    sltu   x6, x1, x30
    sra    x26, x7, x1
    slli   x20, x16, 16
    slti   x20, x2, 1733
    blt    x27, x20, fwd_lbl_25
    addi  x1, x1, 1
fwd_lbl_25:
    addi   x24, x6, -750
    srl    x28, x19, x11
    and    x25, x9, x11
    slli   x12, x12, 24
    sll    x12, x25, x18
    ori    x2, x28, -844
    blt    x12, x27, fwd_lbl_26
    addi  x1, x1, 1
fwd_lbl_26:
    slli   x30, x4, 14
    srli   x22, x12, 27
    bne    x14, x26, fwd_lbl_27
    addi  x1, x1, 1
fwd_lbl_27:
    blt    x23, x15, fwd_lbl_28
    addi  x1, x1, 1
fwd_lbl_28:
    andi   x9, x20, -122
    sh     x6, 176(s0)
    beq    x0, x19, fwd_lbl_29
    addi  x1, x1, 1
fwd_lbl_29:
    bne    x19, x15, fwd_lbl_30
    addi  x1, x1, 1
fwd_lbl_30:
    bltu   x22, x23, fwd_lbl_31
    addi  x1, x1, 1
fwd_lbl_31:
    srai   x18, x12, 10
    bltu   x31, x16, fwd_lbl_32
    addi  x1, x1, 1
fwd_lbl_32:
    slli   x16, x25, 6
    srl    x3, x30, x22
    bge    x26, x13, fwd_lbl_33
    addi  x1, x1, 1
fwd_lbl_33:
    bgeu   x4, x28, fwd_lbl_34
    addi  x1, x1, 1
fwd_lbl_34:
    slti   x7, x3, -739
    sra    x29, x30, x11
    slt    x19, x25, x18
    sb     x23, 276(s0)
    slt    x19, x12, x11
    sub    x5, x16, x11
    bltu   x26, x28, fwd_lbl_35
    addi  x1, x1, 1
fwd_lbl_35:
    sw     x27, 144(s0)
    beq    x0, x10, fwd_lbl_36
    addi  x1, x1, 1
fwd_lbl_36:
    srli   x13, x7, 3
    or     x8, x5, x20
    bltu   x1, x21, fwd_lbl_37
    addi  x1, x1, 1
fwd_lbl_37:
    or     x16, x21, x3
    blt    x9, x1, fwd_lbl_38
    addi  x1, x1, 1
fwd_lbl_38:
    blt    x27, x14, fwd_lbl_39
    addi  x1, x1, 1
fwd_lbl_39:
    srl    x2, x0, x24
    sll    x22, x29, x17
    sra    x22, x25, x21
    sub    x14, x8, x9
    or     x14, x3, x0
    ori    x30, x14, -276
    bne    x24, x21, fwd_lbl_40
    addi  x1, x1, 1
fwd_lbl_40:
    or     x9, x30, x16
    bltu   x28, x0, fwd_lbl_41
    addi  x1, x1, 1
fwd_lbl_41:
    or     x25, x13, x9
    srl    x5, x14, x21
    sb     x9, 784(s0)
    xori   x15, x9, -812
    srai   x29, x25, 28
    addi   x31, x12, 1823
    andi   x23, x2, -387
    sltu   x31, x9, x8
    sh     x0, 164(s0)
    sltu   x30, x19, x19
    addi   x11, x19, -1575
    blt    x12, x14, fwd_lbl_42
    addi  x1, x1, 1
fwd_lbl_42:
    sh     x6, 180(s0)
    add    x16, x31, x1
    srl    x23, x19, x11
    and    x2, x19, x4
    bge    x31, x5, fwd_lbl_43
    addi  x1, x1, 1
fwd_lbl_43:
    slti   x12, x30, 511
    beq    x27, x0, fwd_lbl_44
    addi  x1, x1, 1
fwd_lbl_44:
    bge    x13, x14, fwd_lbl_45
    addi  x1, x1, 1
fwd_lbl_45:
    sll    x11, x23, x5
    add    x29, x24, x22
    sra    x20, x7, x27
    slti   x4, x7, 1254
    xor    x26, x4, x20
    /* Program completion marker */
    li    t0, 0x10008000
    li    t1, 0x1
    sw    t1, 0(t0)
loop_end:
    j     loop_end
