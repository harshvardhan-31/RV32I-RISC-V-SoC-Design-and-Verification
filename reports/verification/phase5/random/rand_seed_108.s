/* Auto-generated constrained-random RV32I program */
/* Seed: 108, Instructions: 200 */
.section .text.init
.globl _start
_start:
    /* Setup stack and data base pointers */
    lui   sp, 0x10008
    addi  sp, sp, 0
    lui   s0, 0x10000
    addi  s0, s0, 0
    /* Initialize general purpose registers */
    addi  x1, x0, -979
    addi  x3, x0, -1353
    addi  x4, x0, 1106
    addi  x5, x0, 217
    addi  x6, x0, 1049
    addi  x7, x0, -444
    addi  x9, x0, -1386
    addi  x10, x0, 405
    addi  x11, x0, -289
    addi  x12, x0, -571
    addi  x13, x0, -394
    addi  x14, x0, 555
    addi  x15, x0, -487
    addi  x16, x0, -1131
    addi  x17, x0, -491
    addi  x18, x0, -1355
    addi  x19, x0, 1411
    addi  x20, x0, -1212
    addi  x21, x0, 596
    addi  x22, x0, 1151
    addi  x23, x0, -303
    addi  x24, x0, -1595
    addi  x25, x0, 1621
    addi  x26, x0, -1771
    addi  x27, x0, 783
    addi  x28, x0, 670
    addi  x29, x0, -106
    addi  x30, x0, -397
    addi  x31, x0, 1965
    sub    x16, x1, x25
    sra    x24, x1, x22
    sb     x11, 740(s0)
    sra    x28, x31, x12
    add    x24, x11, x8
    sll    x5, x28, x2
    slti   x24, x31, -1479
    srl    x15, x28, x11
    sltu   x5, x25, x15
    sll    x3, x18, x24
    or     x5, x3, x2
    slt    x28, x6, x4
    sh     x20, 884(s0)
    bgeu   x10, x27, fwd_lbl_1
    addi  x1, x1, 1
fwd_lbl_1:
    sra    x5, x26, x7
    andi   x3, x31, -477
    srai   x21, x7, 25
    ori    x27, x28, -1130
    add    x2, x27, x11
    bne    x3, x4, fwd_lbl_2
    addi  x1, x1, 1
fwd_lbl_2:
    add    x19, x19, x24
    add    x19, x27, x29
    or     x13, x19, x26
    and    x20, x0, x9
    add    x19, x10, x26
    bltu   x31, x24, fwd_lbl_3
    addi  x1, x1, 1
fwd_lbl_3:
    sll    x31, x19, x8
    bne    x7, x22, fwd_lbl_4
    addi  x1, x1, 1
fwd_lbl_4:
    slti   x19, x18, -1308
    addi   x11, x27, 850
    and    x14, x19, x25
    beq    x31, x18, fwd_lbl_5
    addi  x1, x1, 1
fwd_lbl_5:
    slli   x21, x19, 31
    andi   x19, x0, -190
    andi   x31, x22, 1372
    srl    x15, x21, x5
    lhu    x21, 540(s0)
    addi  x21, x21, 1
    add    x12, x15, x17
    bne    x6, x3, fwd_lbl_6
    addi  x1, x1, 1
fwd_lbl_6:
    beq    x13, x17, fwd_lbl_7
    addi  x1, x1, 1
fwd_lbl_7:
    sub    x21, x8, x30
    slli   x24, x12, 20
    sub    x10, x29, x7
    and    x6, x20, x3
    and    x2, x29, x20
    andi   x20, x11, 1097
    ori    x26, x10, 1831
    srl    x5, x2, x11
    ori    x17, x6, 1686
    bltu   x18, x26, fwd_lbl_8
    addi  x1, x1, 1
fwd_lbl_8:
    sll    x9, x3, x3
    add    x22, x26, x21
    blt    x14, x28, fwd_lbl_9
    addi  x1, x1, 1
fwd_lbl_9:
    xor    x3, x5, x15
    slli   x1, x12, 20
    sll    x5, x9, x17
    or     x10, x13, x5
    slt    x17, x11, x10
    andi   x11, x10, -301
    xori   x9, x9, -699
    sb     x22, 420(s0)
    xori   x4, x6, -166
    xor    x30, x26, x31
    lbu    x24, 136(s0)
    addi  x24, x24, 1
    beq    x28, x16, fwd_lbl_10
    addi  x1, x1, 1
fwd_lbl_10:
    sll    x1, x4, x10
    srl    x5, x20, x26
    slt    x16, x4, x1
    ori    x21, x1, -201
    sh     x17, 944(s0)
    bne    x1, x28, fwd_lbl_11
    addi  x1, x1, 1
fwd_lbl_11:
    srai   x9, x20, 16
    sra    x21, x9, x13
    slli   x31, x6, 21
    sltu   x8, x21, x10
    xori   x18, x11, -618
    slli   x20, x18, 25
    sh     x6, 292(s0)
    lbu    x25, 644(s0)
    addi  x25, x25, 1
    or     x24, x8, x0
    sub    x29, x18, x0
    bltu   x28, x2, fwd_lbl_12
    addi  x1, x1, 1
fwd_lbl_12:
    sra    x28, x25, x2
    slt    x23, x1, x16
    sll    x1, x4, x19
    sltiu  x16, x29, 810
    sra    x26, x29, x22
    slti   x1, x23, -704
    lb     x20, 240(s0)
    addi  x20, x20, 1
    slti   x7, x1, 752
    lw     x12, 528(s0)
    add    x1, x12, x24
    ori    x1, x28, 1010
    sll    x10, x12, x25
    sb     x21, 972(s0)
    xori   x13, x10, -393
    xori   x1, x29, 1207
    and    x1, x16, x1
    sub    x4, x1, x12
    andi   x4, x10, 1817
    xor    x3, x16, x4
    sb     x11, 112(s0)
    slli   x14, x19, 11
    add    x15, x24, x0
    srl    x4, x15, x29
    and    x30, x3, x29
    slt    x5, x3, x29
    bgeu   x4, x24, fwd_lbl_13
    addi  x1, x1, 1
fwd_lbl_13:
    sltu   x6, x1, x9
    ori    x18, x11, -284
    sll    x27, x5, x9
    beq    x20, x5, fwd_lbl_14
    addi  x1, x1, 1
fwd_lbl_14:
    srl    x2, x25, x29
    slti   x18, x18, -1078
    sw     x17, 96(s0)
    slli   x12, x18, 18
    sh     x30, 1000(s0)
    sb     x9, 588(s0)
    blt    x28, x28, fwd_lbl_15
    addi  x1, x1, 1
fwd_lbl_15:
    beq    x13, x26, fwd_lbl_16
    addi  x1, x1, 1
fwd_lbl_16:
    lb     x17, 792(s0)
    sll    x16, x27, x5
    sw     x27, 500(s0)
    bne    x9, x18, fwd_lbl_17
    addi  x1, x1, 1
fwd_lbl_17:
    xor    x20, x25, x10
    sub    x22, x7, x4
    addi   x8, x22, -124
    sll    x13, x8, x16
    sltiu  x6, x31, 1179
    lb     x22, 684(s0)
    andi   x7, x10, 470
    sh     x15, 508(s0)
    lbu    x13, 596(s0)
    slti   x23, x6, -393
    sw     x1, 220(s0)
    or     x28, x8, x25
    xori   x23, x13, 779
    addi   x22, x28, -430
    slt    x8, x28, x24
    ori    x4, x23, 1090
    ori    x4, x23, -1751
    sw     x14, 456(s0)
    addi   x13, x23, -883
    sw     x16, 324(s0)
    or     x2, x21, x23
    sh     x8, 468(s0)
    sltiu  x2, x26, 1448
    slti   x31, x8, -1933
    lb     x17, 876(s0)
    addi  x17, x17, 1
    ori    x6, x30, 83
    bge    x1, x21, fwd_lbl_18
    addi  x1, x1, 1
fwd_lbl_18:
    sra    x8, x5, x17
    bge    x24, x31, fwd_lbl_19
    addi  x1, x1, 1
fwd_lbl_19:
    sub    x14, x23, x9
    addi   x11, x14, -1403
    xor    x17, x7, x14
    slli   x2, x8, 16
    xor    x1, x17, x16
    and    x12, x11, x4
    sll    x15, x9, x27
    bltu   x14, x19, fwd_lbl_20
    addi  x1, x1, 1
fwd_lbl_20:
    bgeu   x8, x4, fwd_lbl_21
    addi  x1, x1, 1
fwd_lbl_21:
    sb     x13, 44(s0)
    srli   x28, x13, 31
    slt    x2, x15, x21
    sll    x31, x12, x13
    xor    x12, x24, x27
    and    x22, x1, x18
    blt    x9, x28, fwd_lbl_22
    addi  x1, x1, 1
fwd_lbl_22:
    lbu    x23, 924(s0)
    slti   x9, x22, 91
    blt    x4, x20, fwd_lbl_23
    addi  x1, x1, 1
fwd_lbl_23:
    srai   x2, x22, 29
    srl    x27, x23, x1
    lhu    x23, 104(s0)
    blt    x7, x9, fwd_lbl_24
    addi  x1, x1, 1
fwd_lbl_24:
    slt    x22, x23, x5
    srai   x21, x27, 12
    bne    x20, x24, fwd_lbl_25
    addi  x1, x1, 1
fwd_lbl_25:
    sh     x19, 640(s0)
    sra    x5, x5, x7
    lh     x1, 452(s0)
    addi  x1, x1, 1
    srl    x14, x19, x17
    slt    x22, x17, x21
    xor    x19, x18, x18
    sb     x2, 1000(s0)
    add    x16, x3, x23
    srl    x21, x14, x1
    lbu    x3, 256(s0)
    addi  x3, x3, 1
    beq    x16, x23, fwd_lbl_26
    addi  x1, x1, 1
fwd_lbl_26:
    srl    x23, x3, x25
    lw     x10, 956(s0)
    sra    x4, x9, x9
    ori    x5, x29, -1354
    xor    x26, x3, x28
    slli   x8, x0, 30
    add    x3, x2, x25
    sub    x15, x26, x31
    sll    x6, x30, x11
    blt    x20, x11, fwd_lbl_27
    addi  x1, x1, 1
fwd_lbl_27:
    /* Program completion marker */
    li    t0, 0x10008000
    li    t1, 0x1
    sw    t1, 0(t0)
loop_end:
    j     loop_end
