/* Auto-generated constrained-random RV32I program */
/* Seed: 104, Instructions: 200 */
.section .text.init
.globl _start
_start:
    /* Setup stack and data base pointers */
    lui   sp, 0x10008
    addi  sp, sp, 0
    lui   s0, 0x10000
    addi  s0, s0, 0
    /* Initialize general purpose registers */
    addi  x1, x0, -1888
    addi  x3, x0, -428
    addi  x4, x0, -184
    addi  x5, x0, 1155
    addi  x6, x0, 660
    addi  x7, x0, -1993
    addi  x9, x0, -1024
    addi  x10, x0, -1912
    addi  x11, x0, -683
    addi  x12, x0, -1189
    addi  x13, x0, -844
    addi  x14, x0, -1081
    addi  x15, x0, -1423
    addi  x16, x0, 652
    addi  x17, x0, 972
    addi  x18, x0, -1550
    addi  x19, x0, -385
    addi  x20, x0, 56
    addi  x21, x0, 1156
    addi  x22, x0, 592
    addi  x23, x0, -643
    addi  x24, x0, 402
    addi  x25, x0, 1307
    addi  x26, x0, -1715
    addi  x27, x0, 1772
    addi  x28, x0, 1600
    addi  x29, x0, -51
    addi  x30, x0, 68
    addi  x31, x0, -576
    beq    x7, x10, fwd_lbl_1
    addi  x1, x1, 1
fwd_lbl_1:
    sub    x12, x12, x6
    slt    x16, x8, x14
    bltu   x11, x2, fwd_lbl_2
    addi  x1, x1, 1
fwd_lbl_2:
    srli   x6, x4, 28
    add    x5, x5, x7
    srl    x21, x30, x12
    lb     x17, 48(s0)
    lw     x7, 516(s0)
    bne    x15, x5, fwd_lbl_3
    addi  x1, x1, 1
fwd_lbl_3:
    sb     x4, 340(s0)
    lh     x13, 432(s0)
    or     x28, x21, x15
    xori   x21, x3, 1116
    srai   x30, x7, 30
    sub    x28, x18, x5
    add    x16, x3, x25
    lhu    x3, 904(s0)
    sltu   x30, x30, x29
    blt    x27, x1, fwd_lbl_4
    addi  x1, x1, 1
fwd_lbl_4:
    sra    x2, x11, x10
    xor    x24, x3, x19
    sub    x8, x31, x6
    sub    x9, x6, x20
    lbu    x24, 424(s0)
    addi  x24, x24, 1
    sltiu  x5, x9, 436
    xori   x31, x15, -1232
    lh     x8, 296(s0)
    sh     x29, 0(s0)
    xor    x6, x9, x18
    beq    x9, x26, fwd_lbl_5
    addi  x1, x1, 1
fwd_lbl_5:
    sub    x14, x23, x15
    ori    x17, x12, -1086
    blt    x30, x16, fwd_lbl_6
    addi  x1, x1, 1
fwd_lbl_6:
    srli   x23, x3, 28
    lb     x11, 96(s0)
    ori    x13, x6, 655
    lbu    x2, 268(s0)
    xori   x31, x17, -1084
    lw     x16, 564(s0)
    addi  x16, x16, 1
    sltu   x14, x9, x13
    sll    x12, x7, x15
    sub    x25, x7, x28
    slt    x17, x2, x6
    sltu   x3, x14, x23
    xori   x8, x1, -277
    sltu   x21, x8, x20
    lhu    x31, 240(s0)
    addi  x31, x31, 1
    and    x16, x31, x5
    slt    x9, x11, x30
    addi   x19, x16, -199
    sh     x12, 600(s0)
    sltu   x5, x15, x13
    slli   x28, x4, 12
    beq    x12, x5, fwd_lbl_7
    addi  x1, x1, 1
fwd_lbl_7:
    xor    x13, x14, x11
    sw     x1, 732(s0)
    slli   x11, x7, 27
    addi   x3, x5, 462
    sltu   x3, x26, x30
    blt    x22, x29, fwd_lbl_8
    addi  x1, x1, 1
fwd_lbl_8:
    sub    x5, x28, x20
    srai   x20, x4, 24
    and    x8, x11, x15
    srli   x28, x2, 0
    sh     x28, 128(s0)
    lw     x13, 456(s0)
    blt    x13, x8, fwd_lbl_9
    addi  x1, x1, 1
fwd_lbl_9:
    andi   x31, x30, 1710
    lh     x20, 544(s0)
    andi   x2, x20, 2036
    xori   x12, x31, 826
    sw     x21, 964(s0)
    and    x24, x24, x31
    slt    x4, x16, x30
    or     x7, x20, x14
    sltiu  x28, x2, 1099
    add    x27, x24, x22
    slli   x26, x4, 8
    bltu   x0, x30, fwd_lbl_10
    addi  x1, x1, 1
fwd_lbl_10:
    xor    x22, x26, x10
    srli   x20, x17, 17
    sll    x29, x0, x14
    ori    x18, x3, 1966
    slt    x11, x20, x21
    slti   x30, x20, -1208
    bgeu   x20, x23, fwd_lbl_11
    addi  x1, x1, 1
fwd_lbl_11:
    sltu   x20, x11, x14
    bgeu   x24, x31, fwd_lbl_12
    addi  x1, x1, 1
fwd_lbl_12:
    ori    x22, x27, 1856
    add    x19, x11, x19
    and    x16, x3, x5
    slti   x18, x9, 1700
    xor    x24, x8, x11
    srli   x4, x10, 12
    xori   x7, x18, 390
    srai   x23, x18, 13
    blt    x25, x4, fwd_lbl_13
    addi  x1, x1, 1
fwd_lbl_13:
    add    x3, x26, x21
    xor    x13, x9, x18
    beq    x8, x26, fwd_lbl_14
    addi  x1, x1, 1
fwd_lbl_14:
    srai   x22, x23, 21
    srli   x19, x22, 19
    xor    x30, x23, x29
    srl    x7, x13, x11
    andi   x23, x19, 1798
    xori   x8, x25, -1153
    bgeu   x26, x20, fwd_lbl_15
    addi  x1, x1, 1
fwd_lbl_15:
    sll    x11, x26, x24
    sh     x11, 732(s0)
    slti   x10, x23, -1403
    slli   x9, x11, 29
    sb     x13, 804(s0)
    sub    x1, x10, x19
    sltiu  x30, x6, 1609
    slt    x17, x14, x23
    xor    x21, x13, x6
    sh     x25, 700(s0)
    sw     x9, 536(s0)
    srai   x7, x17, 30
    sll    x31, x8, x18
    lhu    x10, 516(s0)
    sra    x25, x23, x19
    slti   x23, x31, -37
    addi   x25, x27, 1537
    lb     x2, 932(s0)
    addi  x2, x2, 1
    srl    x11, x25, x12
    andi   x25, x11, -851
    srai   x21, x1, 22
    slt    x2, x11, x24
    lbu    x1, 716(s0)
    sltu   x15, x11, x0
    and    x14, x12, x30
    slt    x1, x16, x23
    sra    x15, x1, x30
    sltiu  x6, x23, 1343
    sltiu  x23, x7, 1329
    sub    x3, x22, x19
    add    x13, x3, x19
    slt    x28, x6, x3
    sll    x28, x16, x14
    srli   x6, x28, 21
    lb     x15, 816(s0)
    addi  x15, x15, 1
    sll    x26, x19, x6
    bne    x7, x28, fwd_lbl_16
    addi  x1, x1, 1
fwd_lbl_16:
    sll    x13, x13, x29
    and    x27, x28, x18
    srai   x19, x13, 2
    slli   x11, x27, 15
    sltiu  x17, x0, -791
    xor    x14, x17, x22
    sll    x3, x16, x28
    xori   x10, x3, -73
    xori   x11, x26, -1629
    xor    x10, x11, x31
    srli   x21, x11, 2
    bltu   x4, x2, fwd_lbl_17
    addi  x1, x1, 1
fwd_lbl_17:
    xori   x19, x21, -671
    srai   x26, x22, 22
    slt    x17, x19, x2
    sltiu  x9, x20, 1721
    slt    x5, x26, x15
    lbu    x19, 188(s0)
    addi  x19, x19, 1
    slt    x14, x5, x23
    srai   x6, x9, 6
    ori    x8, x22, -1552
    bgeu   x11, x18, fwd_lbl_18
    addi  x1, x1, 1
fwd_lbl_18:
    srl    x18, x8, x19
    lb     x4, 552(s0)
    addi  x4, x4, 1
    bltu   x0, x2, fwd_lbl_19
    addi  x1, x1, 1
fwd_lbl_19:
    andi   x4, x30, 594
    xor    x5, x31, x10
    bge    x8, x15, fwd_lbl_20
    addi  x1, x1, 1
fwd_lbl_20:
    sub    x22, x4, x7
    sw     x16, 548(s0)
    bgeu   x10, x20, fwd_lbl_21
    addi  x1, x1, 1
fwd_lbl_21:
    or     x23, x31, x19
    or     x20, x5, x23
    beq    x23, x24, fwd_lbl_22
    addi  x1, x1, 1
fwd_lbl_22:
    sltiu  x16, x20, -153
    srai   x13, x16, 14
    slti   x4, x23, -177
    sll    x30, x13, x17
    and    x1, x5, x0
    slli   x25, x1, 6
    sltu   x7, x30, x15
    sw     x13, 12(s0)
    sub    x14, x7, x12
    sltu   x27, x14, x24
    xori   x14, x4, 268
    sw     x8, 164(s0)
    slti   x19, x25, -573
    xor    x4, x15, x0
    xor    x2, x24, x4
    bltu   x18, x17, fwd_lbl_23
    addi  x1, x1, 1
fwd_lbl_23:
    andi   x15, x2, -593
    sltu   x7, x3, x5
    sra    x26, x19, x28
    srai   x19, x7, 30
    slt    x14, x9, x28
    /* Program completion marker */
    li    t0, 0x10008000
    li    t1, 0x1
    sw    t1, 0(t0)
loop_end:
    j     loop_end
