/* Auto-generated constrained-random RV32I program */
/* Seed: 107, Instructions: 200 */
.section .text.init
.globl _start
_start:
    /* Setup stack and data base pointers */
    lui   sp, 0x10008
    addi  sp, sp, 0
    lui   s0, 0x10000
    addi  s0, s0, 0
    /* Initialize general purpose registers */
    addi  x1, x0, -29
    addi  x3, x0, 1435
    addi  x4, x0, 1904
    addi  x5, x0, 483
    addi  x6, x0, -920
    addi  x7, x0, 1429
    addi  x9, x0, -1033
    addi  x10, x0, 0
    addi  x11, x0, 373
    addi  x12, x0, -1764
    addi  x13, x0, 248
    addi  x14, x0, 519
    addi  x15, x0, -489
    addi  x16, x0, -514
    addi  x17, x0, -462
    addi  x18, x0, -793
    addi  x19, x0, -905
    addi  x20, x0, -48
    addi  x21, x0, 1000
    addi  x22, x0, -1120
    addi  x23, x0, -1422
    addi  x24, x0, -730
    addi  x25, x0, -1530
    addi  x26, x0, 1990
    addi  x27, x0, -511
    addi  x28, x0, -792
    addi  x29, x0, 1704
    addi  x30, x0, 168
    addi  x31, x0, -1324
    or     x3, x19, x25
    beq    x25, x19, fwd_lbl_1
    addi  x1, x1, 1
fwd_lbl_1:
    sub    x20, x5, x13
    lb     x16, 600(s0)
    srli   x11, x0, 24
    beq    x31, x24, fwd_lbl_2
    addi  x1, x1, 1
fwd_lbl_2:
    lhu    x1, 692(s0)
    addi  x1, x1, 1
    bltu   x18, x16, fwd_lbl_3
    addi  x1, x1, 1
fwd_lbl_3:
    sll    x29, x15, x25
    bge    x28, x26, fwd_lbl_4
    addi  x1, x1, 1
fwd_lbl_4:
    bge    x5, x18, fwd_lbl_5
    addi  x1, x1, 1
fwd_lbl_5:
    and    x1, x1, x15
    and    x16, x5, x1
    bltu   x21, x15, fwd_lbl_6
    addi  x1, x1, 1
fwd_lbl_6:
    sub    x5, x1, x28
    bgeu   x13, x3, fwd_lbl_7
    addi  x1, x1, 1
fwd_lbl_7:
    blt    x10, x29, fwd_lbl_8
    addi  x1, x1, 1
fwd_lbl_8:
    beq    x11, x12, fwd_lbl_9
    addi  x1, x1, 1
fwd_lbl_9:
    blt    x20, x19, fwd_lbl_10
    addi  x1, x1, 1
fwd_lbl_10:
    and    x6, x9, x11
    sub    x21, x22, x8
    srai   x20, x28, 28
    sltiu  x5, x13, -455
    add    x13, x20, x6
    bltu   x30, x13, fwd_lbl_11
    addi  x1, x1, 1
fwd_lbl_11:
    slti   x31, x13, -1221
    sra    x9, x17, x6
    lh     x13, 396(s0)
    addi  x13, x13, 1
    sra    x5, x19, x20
    slt    x13, x5, x27
    sra    x23, x26, x25
    sw     x2, 608(s0)
    add    x31, x2, x22
    lh     x13, 32(s0)
    and    x13, x20, x26
    srli   x18, x13, 27
    xori   x23, x25, -1004
    srli   x21, x18, 25
    beq    x0, x11, fwd_lbl_12
    addi  x1, x1, 1
fwd_lbl_12:
    sh     x26, 588(s0)
    lw     x25, 792(s0)
    addi  x25, x25, 1
    lb     x27, 148(s0)
    sra    x29, x23, x21
    sltiu  x29, x23, -280
    sltu   x27, x25, x18
    add    x12, x27, x21
    add    x20, x22, x22
    srl    x19, x6, x14
    and    x20, x14, x0
    add    x27, x12, x30
    sltiu  x5, x20, -897
    slli   x11, x31, 13
    slt    x2, x12, x19
    or     x8, x2, x19
    addi   x20, x27, -1657
    or     x9, x19, x28
    srli   x24, x20, 5
    srl    x12, x0, x27
    ori    x5, x3, 524
    bne    x31, x31, fwd_lbl_13
    addi  x1, x1, 1
fwd_lbl_13:
    slt    x1, x31, x9
    sub    x16, x14, x20
    srl    x18, x7, x7
    srli   x15, x5, 3
    srl    x27, x14, x26
    slt    x12, x18, x15
    and    x31, x16, x3
    xori   x2, x0, -2038
    xori   x19, x8, 1328
    srl    x14, x5, x14
    or     x20, x27, x24
    srl    x10, x0, x18
    ori    x2, x28, -1342
    and    x15, x31, x9
    slt    x5, x14, x24
    and    x2, x16, x30
    xori   x1, x1, -1228
    blt    x21, x3, fwd_lbl_14
    addi  x1, x1, 1
fwd_lbl_14:
    xori   x28, x2, -1247
    or     x15, x17, x6
    andi   x30, x7, 160
    sltu   x29, x1, x8
    lh     x24, 524(s0)
    bgeu   x5, x27, fwd_lbl_15
    addi  x1, x1, 1
fwd_lbl_15:
    srli   x17, x8, 31
    addi   x4, x30, 1118
    sltiu  x25, x29, 646
    blt    x19, x31, fwd_lbl_16
    addi  x1, x1, 1
fwd_lbl_16:
    sra    x21, x4, x17
    sub    x29, x25, x16
    beq    x21, x17, fwd_lbl_17
    addi  x1, x1, 1
fwd_lbl_17:
    srai   x26, x3, 2
    sltiu  x22, x4, -1624
    addi   x23, x30, 907
    lw     x26, 820(s0)
    addi  x26, x26, 1
    sra    x29, x22, x0
    bltu   x22, x14, fwd_lbl_18
    addi  x1, x1, 1
fwd_lbl_18:
    sll    x1, x27, x0
    slli   x13, x25, 15
    bge    x24, x17, fwd_lbl_19
    addi  x1, x1, 1
fwd_lbl_19:
    sra    x21, x5, x16
    slli   x6, x22, 29
    slt    x4, x21, x0
    sltu   x23, x23, x31
    sh     x17, 504(s0)
    bge    x18, x19, fwd_lbl_20
    addi  x1, x1, 1
fwd_lbl_20:
    slt    x22, x21, x25
    srl    x25, x15, x23
    slt    x1, x25, x30
    ori    x26, x16, 214
    sh     x13, 908(s0)
    andi   x23, x22, -210
    xor    x16, x25, x6
    bge    x21, x4, fwd_lbl_21
    addi  x1, x1, 1
fwd_lbl_21:
    sltu   x11, x22, x8
    and    x13, x16, x3
    sw     x2, 708(s0)
    ori    x17, x5, 112
    lbu    x12, 724(s0)
    srai   x15, x13, 25
    bge    x1, x30, fwd_lbl_22
    addi  x1, x1, 1
fwd_lbl_22:
    add    x5, x17, x30
    lbu    x13, 168(s0)
    slt    x22, x12, x28
    srli   x10, x3, 29
    slti   x12, x11, -642
    add    x1, x12, x31
    srli   x23, x22, 3
    sb     x19, 1016(s0)
    xori   x24, x7, -1525
    sb     x25, 236(s0)
    sh     x21, 792(s0)
    srli   x12, x28, 13
    sw     x4, 400(s0)
    or     x27, x24, x9
    xor    x19, x24, x9
    andi   x25, x29, -986
    sltiu  x6, x23, 8
    bltu   x2, x3, fwd_lbl_23
    addi  x1, x1, 1
fwd_lbl_23:
    srl    x28, x19, x18
    sra    x8, x28, x11
    or     x31, x28, x3
    add    x13, x16, x29
    bltu   x17, x31, fwd_lbl_24
    addi  x1, x1, 1
fwd_lbl_24:
    bge    x19, x15, fwd_lbl_25
    addi  x1, x1, 1
fwd_lbl_25:
    and    x7, x19, x7
    or     x12, x28, x30
    sltu   x22, x8, x16
    sltu   x5, x27, x11
    add    x3, x22, x23
    add    x7, x30, x10
    and    x9, x13, x25
    srai   x17, x9, 10
    bgeu   x31, x6, fwd_lbl_26
    addi  x1, x1, 1
fwd_lbl_26:
    add    x8, x3, x29
    and    x31, x17, x24
    and    x30, x12, x26
    lhu    x3, 360(s0)
    srai   x7, x24, 6
    sltiu  x12, x4, -1255
    addi   x31, x15, -790
    sll    x9, x31, x16
    bgeu   x6, x13, fwd_lbl_27
    addi  x1, x1, 1
fwd_lbl_27:
    srl    x26, x28, x19
    srli   x3, x31, 6
    add    x1, x3, x5
    addi   x17, x31, 725
    srl    x21, x16, x2
    bge    x12, x14, fwd_lbl_28
    addi  x1, x1, 1
fwd_lbl_28:
    andi   x25, x10, 486
    sw     x2, 848(s0)
    sw     x11, 868(s0)
    addi   x24, x25, 82
    andi   x5, x25, -384
    sh     x24, 208(s0)
    sltiu  x5, x17, -830
    srl    x1, x5, x7
    add    x28, x24, x9
    slt    x28, x24, x0
    bgeu   x18, x9, fwd_lbl_29
    addi  x1, x1, 1
fwd_lbl_29:
    sltu   x21, x28, x8
    bltu   x19, x8, fwd_lbl_30
    addi  x1, x1, 1
fwd_lbl_30:
    add    x16, x28, x13
    beq    x25, x30, fwd_lbl_31
    addi  x1, x1, 1
fwd_lbl_31:
    blt    x13, x7, fwd_lbl_32
    addi  x1, x1, 1
fwd_lbl_32:
    lw     x3, 176(s0)
    addi  x3, x3, 1
    srl    x9, x3, x19
    and    x14, x18, x12
    sb     x12, 536(s0)
    xor    x15, x21, x0
    lb     x21, 528(s0)
    blt    x6, x16, fwd_lbl_33
    addi  x1, x1, 1
fwd_lbl_33:
    slt    x10, x15, x11
    or     x30, x10, x25
    add    x17, x1, x0
    sltu   x20, x12, x6
    xor    x2, x2, x22
    sub    x7, x17, x28
    sltu   x5, x10, x13
    sltiu  x20, x8, -452
    /* Program completion marker */
    li    t0, 0x10008000
    li    t1, 0x1
    sw    t1, 0(t0)
loop_end:
    j     loop_end
