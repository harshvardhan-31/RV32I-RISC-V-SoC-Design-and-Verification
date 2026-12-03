/* Auto-generated constrained-random RV32I program */
/* Seed: 110, Instructions: 200 */
.section .text.init
.globl _start
_start:
    /* Setup stack and data base pointers */
    lui   sp, 0x10008
    addi  sp, sp, 0
    lui   s0, 0x10000
    addi  s0, s0, 0
    /* Initialize general purpose registers */
    addi  x1, x0, 1130
    addi  x3, x0, -19
    addi  x4, x0, 1322
    addi  x5, x0, 1901
    addi  x6, x0, 193
    addi  x7, x0, -1434
    addi  x9, x0, 1365
    addi  x10, x0, 541
    addi  x11, x0, -1720
    addi  x12, x0, -1096
    addi  x13, x0, -1386
    addi  x14, x0, -816
    addi  x15, x0, 1573
    addi  x16, x0, -1942
    addi  x17, x0, 1434
    addi  x18, x0, -153
    addi  x19, x0, 226
    addi  x20, x0, 316
    addi  x21, x0, 923
    addi  x22, x0, 928
    addi  x23, x0, -1163
    addi  x24, x0, 1286
    addi  x25, x0, 1703
    addi  x26, x0, 198
    addi  x27, x0, -1008
    addi  x28, x0, -456
    addi  x29, x0, 68
    addi  x30, x0, 1316
    addi  x31, x0, 1817
    sub    x16, x21, x21
    or     x27, x4, x11
    and    x1, x16, x25
    sra    x11, x23, x2
    slt    x28, x5, x20
    andi   x16, x28, -664
    bltu   x7, x2, fwd_lbl_1
    addi  x1, x1, 1
fwd_lbl_1:
    bne    x9, x7, fwd_lbl_2
    addi  x1, x1, 1
fwd_lbl_2:
    slti   x28, x3, -1399
    lw     x24, 24(s0)
    addi  x24, x24, 1
    and    x18, x11, x5
    sub    x1, x31, x4
    lbu    x28, 808(s0)
    slti   x27, x24, -134
    bge    x31, x18, fwd_lbl_3
    addi  x1, x1, 1
fwd_lbl_3:
    bltu   x12, x29, fwd_lbl_4
    addi  x1, x1, 1
fwd_lbl_4:
    and    x5, x24, x25
    add    x10, x16, x15
    sltu   x25, x13, x24
    and    x3, x27, x26
    sw     x25, 700(s0)
    slli   x22, x5, 9
    slli   x28, x10, 10
    bne    x17, x15, fwd_lbl_5
    addi  x1, x1, 1
fwd_lbl_5:
    slti   x25, x16, -2020
    sltiu  x28, x16, 64
    sra    x30, x22, x15
    blt    x31, x1, fwd_lbl_6
    addi  x1, x1, 1
fwd_lbl_6:
    sll    x13, x28, x14
    srl    x22, x28, x2
    sw     x28, 780(s0)
    or     x27, x6, x9
    sh     x7, 1016(s0)
    sltu   x19, x29, x4
    sltiu  x23, x2, -1687
    or     x28, x20, x6
    sb     x21, 560(s0)
    srli   x25, x25, 20
    sub    x7, x0, x0
    or     x19, x4, x9
    lb     x2, 444(s0)
    addi  x2, x2, 1
    bne    x24, x0, fwd_lbl_7
    addi  x1, x1, 1
fwd_lbl_7:
    and    x5, x8, x9
    sra    x27, x8, x19
    sub    x20, x5, x29
    and    x1, x29, x11
    sltu   x30, x2, x23
    beq    x28, x17, fwd_lbl_8
    addi  x1, x1, 1
fwd_lbl_8:
    sltiu  x5, x31, 1545
    bltu   x11, x5, fwd_lbl_9
    addi  x1, x1, 1
fwd_lbl_9:
    add    x25, x26, x13
    slt    x21, x5, x9
    lb     x8, 296(s0)
    addi  x8, x8, 1
    or     x30, x30, x10
    srl    x8, x21, x5
    xor    x29, x6, x16
    sra    x30, x7, x15
    sub    x14, x1, x7
    srli   x5, x19, 10
    bne    x5, x28, fwd_lbl_10
    addi  x1, x1, 1
fwd_lbl_10:
    bltu   x8, x19, fwd_lbl_11
    addi  x1, x1, 1
fwd_lbl_11:
    sltu   x13, x3, x14
    srli   x27, x27, 10
    sb     x0, 152(s0)
    srl    x30, x13, x15
    xori   x18, x30, -199
    slti   x31, x5, 1510
    bge    x13, x19, fwd_lbl_12
    addi  x1, x1, 1
fwd_lbl_12:
    slt    x4, x8, x17
    srai   x19, x1, 31
    lbu    x22, 204(s0)
    bge    x5, x28, fwd_lbl_13
    addi  x1, x1, 1
fwd_lbl_13:
    slti   x22, x9, 1076
    andi   x23, x31, 1478
    add    x5, x23, x28
    bne    x15, x13, fwd_lbl_14
    addi  x1, x1, 1
fwd_lbl_14:
    sltiu  x10, x5, 1976
    bge    x9, x2, fwd_lbl_15
    addi  x1, x1, 1
fwd_lbl_15:
    srai   x6, x15, 25
    slli   x14, x22, 17
    sub    x4, x14, x13
    sll    x28, x7, x3
    slti   x16, x8, -325
    lh     x29, 212(s0)
    or     x11, x21, x16
    sb     x30, 848(s0)
    lb     x2, 420(s0)
    blt    x24, x30, fwd_lbl_16
    addi  x1, x1, 1
fwd_lbl_16:
    andi   x1, x2, 397
    bge    x23, x28, fwd_lbl_17
    addi  x1, x1, 1
fwd_lbl_17:
    add    x7, x11, x15
    bgeu   x27, x28, fwd_lbl_18
    addi  x1, x1, 1
fwd_lbl_18:
    sub    x7, x13, x11
    or     x20, x5, x31
    bltu   x27, x1, fwd_lbl_19
    addi  x1, x1, 1
fwd_lbl_19:
    xori   x31, x31, -48
    slti   x6, x7, 1988
    sll    x16, x2, x15
    andi   x1, x10, -950
    addi   x30, x31, -1157
    lw     x29, 124(s0)
    xori   x27, x31, -112
    bge    x28, x0, fwd_lbl_20
    addi  x1, x1, 1
fwd_lbl_20:
    and    x9, x27, x20
    bgeu   x22, x25, fwd_lbl_21
    addi  x1, x1, 1
fwd_lbl_21:
    srli   x19, x23, 22
    or     x1, x13, x15
    sra    x13, x19, x17
    sra    x17, x19, x27
    xor    x27, x7, x12
    sltu   x22, x17, x0
    srli   x23, x0, 21
    lw     x30, 64(s0)
    addi  x30, x30, 1
    srli   x13, x14, 21
    slt    x21, x18, x14
    srli   x7, x5, 8
    sra    x16, x20, x31
    slli   x16, x7, 10
    srl    x15, x7, x31
    sltiu  x8, x7, -176
    lb     x4, 260(s0)
    srl    x17, x13, x21
    sra    x13, x21, x24
    sll    x2, x19, x1
    lw     x30, 960(s0)
    bne    x12, x23, fwd_lbl_22
    addi  x1, x1, 1
fwd_lbl_22:
    slli   x3, x10, 31
    addi   x22, x30, -4
    sltu   x13, x17, x11
    xor    x17, x15, x6
    sw     x4, 504(s0)
    bltu   x16, x4, fwd_lbl_23
    addi  x1, x1, 1
fwd_lbl_23:
    lh     x29, 628(s0)
    slti   x28, x3, -444
    andi   x26, x28, 192
    and    x8, x13, x4
    andi   x29, x8, -1038
    slli   x18, x28, 22
    lw     x16, 348(s0)
    srl    x28, x26, x14
    lb     x26, 624(s0)
    addi  x26, x26, 1
    srl    x30, x31, x16
    blt    x27, x30, fwd_lbl_24
    addi  x1, x1, 1
fwd_lbl_24:
    lh     x20, 228(s0)
    slt    x24, x25, x14
    slli   x20, x30, 18
    sub    x7, x1, x21
    addi   x18, x30, 465
    xori   x10, x20, -1343
    sb     x4, 508(s0)
    and    x27, x4, x28
    sw     x2, 240(s0)
    add    x29, x21, x14
    sw     x17, 728(s0)
    sll    x13, x31, x10
    bltu   x8, x12, fwd_lbl_25
    addi  x1, x1, 1
fwd_lbl_25:
    slli   x24, x26, 6
    sra    x6, x24, x19
    sltiu  x23, x1, 1173
    srl    x20, x26, x7
    xori   x29, x13, 2038
    or     x23, x20, x28
    or     x11, x8, x2
    slti   x10, x10, 669
    sll    x2, x23, x6
    addi   x31, x1, 231
    ori    x21, x3, 1295
    sll    x17, x2, x11
    srai   x11, x12, 26
    slli   x16, x3, 17
    lw     x27, 628(s0)
    addi  x27, x27, 1
    sb     x16, 780(s0)
    add    x3, x17, x23
    add    x31, x22, x2
    add    x18, x31, x7
    sra    x30, x0, x10
    slt    x26, x24, x3
    xori   x25, x21, -1840
    srl    x16, x28, x24
    bge    x28, x18, fwd_lbl_26
    addi  x1, x1, 1
fwd_lbl_26:
    slti   x8, x18, 1545
    lw     x26, 132(s0)
    srai   x1, x8, 29
    xor    x17, x16, x24
    srai   x14, x1, 3
    sltiu  x24, x6, -1295
    bgeu   x11, x4, fwd_lbl_27
    addi  x1, x1, 1
fwd_lbl_27:
    add    x7, x19, x2
    lw     x15, 768(s0)
    addi  x15, x15, 1
    beq    x28, x20, fwd_lbl_28
    addi  x1, x1, 1
fwd_lbl_28:
    lbu    x11, 224(s0)
    andi   x14, x24, -624
    beq    x2, x24, fwd_lbl_29
    addi  x1, x1, 1
fwd_lbl_29:
    sltu   x8, x27, x9
    srai   x14, x4, 8
    slti   x20, x2, 1610
    blt    x19, x4, fwd_lbl_30
    addi  x1, x1, 1
fwd_lbl_30:
    sw     x28, 164(s0)
    bne    x1, x3, fwd_lbl_31
    addi  x1, x1, 1
fwd_lbl_31:
    sra    x12, x14, x13
    /* Program completion marker */
    li    t0, 0x10008000
    li    t1, 0x1
    sw    t1, 0(t0)
loop_end:
    j     loop_end
