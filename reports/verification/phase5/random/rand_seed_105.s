/* Auto-generated constrained-random RV32I program */
/* Seed: 105, Instructions: 200 */
.section .text.init
.globl _start
_start:
    /* Setup stack and data base pointers */
    lui   sp, 0x10008
    addi  sp, sp, 0
    lui   s0, 0x10000
    addi  s0, s0, 0
    /* Initialize general purpose registers */
    addi  x1, x0, 811
    addi  x3, x0, -1160
    addi  x4, x0, -2032
    addi  x5, x0, 509
    addi  x6, x0, 693
    addi  x7, x0, 350
    addi  x9, x0, -707
    addi  x10, x0, 805
    addi  x11, x0, -691
    addi  x12, x0, -840
    addi  x13, x0, -1229
    addi  x14, x0, 1196
    addi  x15, x0, 829
    addi  x16, x0, -664
    addi  x17, x0, 1475
    addi  x18, x0, 1117
    addi  x19, x0, 1723
    addi  x20, x0, 2021
    addi  x21, x0, -187
    addi  x22, x0, -549
    addi  x23, x0, 498
    addi  x24, x0, 6
    addi  x25, x0, -1547
    addi  x26, x0, 633
    addi  x27, x0, -1095
    addi  x28, x0, 887
    addi  x29, x0, -528
    addi  x30, x0, 1166
    addi  x31, x0, 1968
    lbu    x14, 252(s0)
    lb     x28, 984(s0)
    bltu   x12, x13, fwd_lbl_1
    addi  x1, x1, 1
fwd_lbl_1:
    sll    x25, x27, x28
    sw     x4, 64(s0)
    xor    x22, x15, x23
    andi   x30, x5, 1983
    lh     x25, 176(s0)
    addi  x25, x25, 1
    beq    x23, x11, fwd_lbl_2
    addi  x1, x1, 1
fwd_lbl_2:
    sh     x7, 552(s0)
    srai   x18, x30, 0
    ori    x25, x13, -1646
    sltiu  x25, x15, 815
    sll    x21, x25, x21
    xori   x9, x25, 245
    or     x30, x2, x2
    andi   x22, x21, 1577
    ori    x16, x0, -1837
    srli   x24, x9, 11
    addi   x12, x30, 1050
    bgeu   x26, x5, fwd_lbl_3
    addi  x1, x1, 1
fwd_lbl_3:
    srli   x17, x4, 24
    sltu   x26, x22, x29
    lw     x4, 376(s0)
    andi   x22, x1, 1868
    slti   x9, x29, 554
    slt    x9, x13, x24
    sll    x7, x9, x16
    bge    x26, x20, fwd_lbl_4
    addi  x1, x1, 1
fwd_lbl_4:
    bltu   x0, x15, fwd_lbl_5
    addi  x1, x1, 1
fwd_lbl_5:
    srl    x13, x30, x30
    lbu    x29, 688(s0)
    addi  x29, x29, 1
    bge    x24, x30, fwd_lbl_6
    addi  x1, x1, 1
fwd_lbl_6:
    sra    x30, x11, x17
    slt    x9, x7, x17
    sltu   x2, x10, x2
    srli   x2, x13, 20
    ori    x11, x30, -570
    lhu    x7, 904(s0)
    bltu   x16, x23, fwd_lbl_7
    addi  x1, x1, 1
fwd_lbl_7:
    sh     x22, 888(s0)
    lhu    x24, 724(s0)
    bgeu   x24, x10, fwd_lbl_8
    addi  x1, x1, 1
fwd_lbl_8:
    and    x13, x11, x7
    srl    x6, x24, x25
    sltu   x2, x7, x21
    srai   x26, x7, 18
    sub    x3, x20, x2
    srli   x7, x6, 10
    addi   x27, x24, -725
    xor    x26, x5, x14
    add    x31, x3, x28
    bge    x15, x12, fwd_lbl_9
    addi  x1, x1, 1
fwd_lbl_9:
    srl    x20, x17, x0
    slt    x23, x1, x31
    andi   x17, x31, -1984
    sll    x29, x9, x9
    srli   x17, x9, 10
    or     x24, x4, x19
    and    x24, x13, x25
    sh     x15, 880(s0)
    sb     x14, 24(s0)
    srai   x20, x8, 14
    sub    x5, x21, x10
    blt    x19, x5, fwd_lbl_10
    addi  x1, x1, 1
fwd_lbl_10:
    slt    x23, x11, x14
    sltu   x21, x16, x14
    xori   x7, x28, 274
    sub    x14, x5, x26
    sltu   x13, x14, x12
    slti   x17, x14, 1661
    xori   x18, x29, 758
    sb     x22, 532(s0)
    bltu   x24, x5, fwd_lbl_11
    addi  x1, x1, 1
fwd_lbl_11:
    xor    x13, x24, x9
    srl    x10, x3, x15
    blt    x5, x7, fwd_lbl_12
    addi  x1, x1, 1
fwd_lbl_12:
    srl    x6, x4, x29
    slli   x23, x10, 29
    bgeu   x14, x21, fwd_lbl_13
    addi  x1, x1, 1
fwd_lbl_13:
    sb     x20, 140(s0)
    xor    x31, x21, x11
    or     x12, x8, x10
    ori    x13, x11, -620
    and    x14, x12, x23
    bge    x12, x25, fwd_lbl_14
    addi  x1, x1, 1
fwd_lbl_14:
    slt    x5, x6, x27
    ori    x21, x31, 90
    sltu   x10, x5, x28
    sltu   x18, x1, x29
    srai   x31, x18, 7
    sll    x19, x20, x31
    sb     x12, 68(s0)
    andi   x21, x19, -662
    and    x2, x21, x30
    blt    x12, x28, fwd_lbl_15
    addi  x1, x1, 1
fwd_lbl_15:
    sw     x5, 560(s0)
    bgeu   x19, x15, fwd_lbl_16
    addi  x1, x1, 1
fwd_lbl_16:
    or     x13, x21, x18
    slt    x26, x2, x21
    and    x29, x2, x2
    slli   x1, x27, 18
    sb     x2, 264(s0)
    ori    x7, x31, -1197
    lhu    x28, 760(s0)
    slt    x18, x4, x5
    or     x30, x1, x31
    slti   x25, x18, 1365
    sltiu  x5, x7, 2029
    sltu   x27, x18, x31
    lw     x28, 712(s0)
    xor    x16, x5, x30
    bne    x0, x29, fwd_lbl_17
    addi  x1, x1, 1
fwd_lbl_17:
    xor    x22, x25, x25
    bne    x16, x7, fwd_lbl_18
    addi  x1, x1, 1
fwd_lbl_18:
    bge    x31, x31, fwd_lbl_19
    addi  x1, x1, 1
fwd_lbl_19:
    xori   x31, x28, -2037
    and    x13, x30, x19
    slli   x30, x28, 26
    sh     x18, 456(s0)
    sw     x10, 600(s0)
    sra    x7, x13, x8
    sltiu  x6, x30, -1422
    add    x24, x28, x5
    andi   x13, x30, -91
    srl    x2, x7, x31
    sltiu  x19, x2, -1193
    sra    x14, x2, x24
    add    x3, x3, x28
    lb     x18, 732(s0)
    sltu   x8, x0, x10
    slt    x17, x19, x25
    add    x21, x29, x12
    xori   x18, x18, -399
    sltu   x1, x21, x6
    and    x24, x26, x18
    bge    x18, x17, fwd_lbl_20
    addi  x1, x1, 1
fwd_lbl_20:
    addi   x17, x21, -1313
    sra    x24, x2, x9
    beq    x9, x25, fwd_lbl_21
    addi  x1, x1, 1
fwd_lbl_21:
    or     x8, x16, x18
    andi   x6, x9, -396
    sb     x19, 356(s0)
    xor    x9, x14, x6
    or     x4, x27, x27
    sll    x1, x0, x7
    sltiu  x13, x4, -226
    xor    x16, x3, x23
    xor    x8, x9, x28
    bne    x16, x25, fwd_lbl_22
    addi  x1, x1, 1
fwd_lbl_22:
    andi   x26, x8, 1923
    lbu    x29, 1012(s0)
    addi  x29, x29, 1
    xor    x6, x29, x29
    bltu   x26, x13, fwd_lbl_23
    addi  x1, x1, 1
fwd_lbl_23:
    srl    x24, x9, x2
    srai   x18, x8, 16
    sub    x30, x22, x30
    lb     x9, 804(s0)
    sra    x27, x9, x30
    sll    x22, x15, x17
    andi   x17, x31, -277
    srli   x30, x16, 18
    bne    x24, x12, fwd_lbl_24
    addi  x1, x1, 1
fwd_lbl_24:
    ori    x5, x9, 240
    slti   x21, x7, -1241
    bltu   x5, x28, fwd_lbl_25
    addi  x1, x1, 1
fwd_lbl_25:
    xor    x22, x19, x6
    sltu   x24, x12, x2
    sub    x10, x30, x3
    andi   x31, x10, 1313
    sll    x26, x15, x27
    lbu    x23, 908(s0)
    lbu    x13, 576(s0)
    sltu   x19, x26, x30
    slti   x7, x1, -1397
    srl    x15, x13, x2
    xor    x1, x12, x30
    xor    x26, x7, x2
    and    x7, x8, x12
    beq    x4, x3, fwd_lbl_26
    addi  x1, x1, 1
fwd_lbl_26:
    sltu   x12, x7, x22
    andi   x11, x12, 1782
    srai   x7, x12, 11
    bgeu   x13, x14, fwd_lbl_27
    addi  x1, x1, 1
fwd_lbl_27:
    andi   x27, x1, -282
    sll    x13, x24, x28
    sll    x2, x11, x6
    or     x31, x27, x26
    add    x27, x7, x11
    xor    x6, x5, x18
    slt    x3, x2, x3
    or     x12, x6, x4
    bltu   x29, x27, fwd_lbl_28
    addi  x1, x1, 1
fwd_lbl_28:
    sub    x25, x15, x21
    lh     x14, 792(s0)
    slli   x2, x12, 10
    slli   x7, x25, 23
    sltu   x6, x24, x10
    sh     x8, 476(s0)
    andi   x14, x13, 1667
    /* Program completion marker */
    li    t0, 0x10008000
    li    t1, 0x1
    sw    t1, 0(t0)
loop_end:
    j     loop_end
