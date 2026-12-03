/* Auto-generated constrained-random RV32I program */
/* Seed: 103, Instructions: 200 */
.section .text.init
.globl _start
_start:
    /* Setup stack and data base pointers */
    lui   sp, 0x10008
    addi  sp, sp, 0
    lui   s0, 0x10000
    addi  s0, s0, 0
    /* Initialize general purpose registers */
    addi  x1, x0, 1689
    addi  x3, x0, -288
    addi  x4, x0, -1409
    addi  x5, x0, -1050
    addi  x6, x0, 1083
    addi  x7, x0, 1729
    addi  x9, x0, 721
    addi  x10, x0, -1076
    addi  x11, x0, 1958
    addi  x12, x0, -1375
    addi  x13, x0, -966
    addi  x14, x0, -226
    addi  x15, x0, -1846
    addi  x16, x0, -1688
    addi  x17, x0, -204
    addi  x18, x0, -1170
    addi  x19, x0, -1003
    addi  x20, x0, 357
    addi  x21, x0, -546
    addi  x22, x0, 1306
    addi  x23, x0, 1351
    addi  x24, x0, -192
    addi  x25, x0, -10
    addi  x26, x0, -1343
    addi  x27, x0, 975
    addi  x28, x0, -389
    addi  x29, x0, -258
    addi  x30, x0, 1840
    addi  x31, x0, 7
    lbu    x7, 940(s0)
    and    x5, x26, x16
    blt    x6, x5, fwd_lbl_1
    addi  x1, x1, 1
fwd_lbl_1:
    sub    x30, x6, x24
    sltu   x20, x25, x24
    lh     x15, 132(s0)
    add    x18, x5, x15
    slli   x5, x18, 5
    srli   x15, x15, 5
    sltiu  x9, x14, -1272
    bne    x11, x17, fwd_lbl_2
    addi  x1, x1, 1
fwd_lbl_2:
    add    x23, x31, x22
    sub    x28, x1, x24
    slli   x27, x9, 18
    srai   x11, x26, 16
    sltu   x15, x28, x26
    sra    x29, x0, x7
    sltiu  x5, x27, 1731
    sb     x7, 24(s0)
    ori    x17, x15, -1654
    sh     x27, 504(s0)
    blt    x24, x30, fwd_lbl_3
    addi  x1, x1, 1
fwd_lbl_3:
    sltu   x17, x29, x14
    blt    x18, x5, fwd_lbl_4
    addi  x1, x1, 1
fwd_lbl_4:
    bgeu   x3, x17, fwd_lbl_5
    addi  x1, x1, 1
fwd_lbl_5:
    ori    x17, x15, -84
    srl    x11, x5, x7
    sll    x25, x29, x17
    sll    x23, x17, x6
    slti   x22, x19, -761
    bgeu   x20, x28, fwd_lbl_6
    addi  x1, x1, 1
fwd_lbl_6:
    sh     x10, 288(s0)
    sltiu  x31, x27, -1211
    xor    x23, x31, x2
    srai   x7, x23, 18
    sll    x24, x23, x17
    sra    x10, x7, x13
    or     x25, x10, x29
    and    x10, x10, x15
    xor    x20, x10, x10
    sb     x30, 916(s0)
    xori   x2, x24, -1867
    and    x23, x10, x11
    sra    x1, x8, x15
    srl    x7, x15, x6
    sll    x20, x30, x8
    addi   x30, x24, -1532
    ori    x21, x31, 1252
    or     x24, x0, x19
    sltu   x10, x12, x1
    sltu   x16, x19, x1
    slli   x19, x10, 19
    slt    x31, x10, x9
    sw     x13, 364(s0)
    sh     x2, 708(s0)
    slti   x28, x16, -1028
    sb     x25, 880(s0)
    slli   x6, x2, 31
    slli   x29, x19, 21
    srl    x18, x10, x7
    sll    x3, x22, x6
    sll    x27, x22, x11
    beq    x16, x24, fwd_lbl_7
    addi  x1, x1, 1
fwd_lbl_7:
    addi   x4, x16, -573
    addi   x2, x4, 1415
    srli   x5, x27, 7
    lh     x18, 96(s0)
    sltiu  x15, x4, 1857
    andi   x28, x5, 207
    lb     x3, 716(s0)
    slti   x25, x28, 1380
    slt    x13, x11, x9
    bge    x7, x28, fwd_lbl_8
    addi  x1, x1, 1
fwd_lbl_8:
    or     x5, x23, x26
    andi   x18, x9, 1611
    and    x17, x18, x11
    bgeu   x14, x7, fwd_lbl_9
    addi  x1, x1, 1
fwd_lbl_9:
    sll    x22, x16, x25
    add    x2, x21, x8
    srli   x6, x8, 0
    and    x26, x17, x26
    slti   x18, x25, -257
    or     x5, x11, x13
    srl    x20, x5, x14
    andi   x10, x6, 1256
    xori   x22, x5, -1208
    lbu    x25, 544(s0)
    slt    x9, x10, x30
    sltu   x3, x9, x17
    sll    x17, x10, x21
    sltu   x24, x29, x13
    bgeu   x8, x12, fwd_lbl_10
    addi  x1, x1, 1
fwd_lbl_10:
    srai   x9, x23, 29
    slli   x20, x3, 25
    srl    x11, x3, x8
    srli   x22, x11, 19
    slt    x13, x22, x29
    add    x24, x13, x20
    xori   x8, x11, -1872
    xori   x7, x15, -1513
    lb     x20, 236(s0)
    slt    x19, x1, x27
    sb     x17, 88(s0)
    sub    x9, x20, x1
    sll    x13, x4, x29
    bne    x18, x18, fwd_lbl_11
    addi  x1, x1, 1
fwd_lbl_11:
    and    x3, x13, x4
    lh     x31, 360(s0)
    addi  x31, x31, 1
    sub    x26, x7, x1
    and    x22, x26, x9
    lh     x15, 532(s0)
    sw     x25, 432(s0)
    xor    x26, x15, x26
    sltiu  x29, x15, 1288
    xor    x30, x29, x21
    slt    x3, x4, x13
    andi   x31, x7, 1887
    ori    x30, x14, 1192
    sltu   x26, x0, x9
    sub    x12, x26, x7
    sltu   x5, x21, x16
    or     x23, x2, x1
    sltu   x2, x26, x1
    sub    x23, x16, x23
    sll    x15, x5, x15
    sll    x8, x23, x20
    sltiu  x23, x2, -1894
    lb     x27, 664(s0)
    slli   x28, x23, 3
    blt    x29, x17, fwd_lbl_12
    addi  x1, x1, 1
fwd_lbl_12:
    or     x22, x23, x3
    srl    x28, x28, x8
    addi   x19, x27, -1577
    lb     x18, 44(s0)
    srli   x5, x3, 5
    sw     x5, 672(s0)
    sb     x5, 344(s0)
    sll    x21, x28, x30
    andi   x26, x19, 1689
    xor    x14, x21, x29
    andi   x18, x10, -1195
    sll    x28, x1, x17
    ori    x30, x14, 60
    sll    x11, x18, x3
    slti   x16, x28, -1554
    sltu   x31, x16, x24
    sub    x11, x9, x13
    bge    x28, x28, fwd_lbl_13
    addi  x1, x1, 1
fwd_lbl_13:
    srli   x21, x11, 31
    lh     x19, 800(s0)
    addi  x19, x19, 1
    bge    x24, x19, fwd_lbl_14
    addi  x1, x1, 1
fwd_lbl_14:
    slti   x12, x11, -459
    slli   x25, x26, 22
    slti   x10, x10, -373
    sw     x30, 320(s0)
    sub    x12, x29, x30
    sh     x28, 340(s0)
    sra    x16, x9, x5
    slti   x5, x5, -609
    add    x12, x15, x8
    add    x21, x12, x29
    xori   x19, x21, 180
    srl    x21, x12, x26
    srai   x15, x21, 1
    lhu    x19, 308(s0)
    bne    x27, x14, fwd_lbl_15
    addi  x1, x1, 1
fwd_lbl_15:
    sll    x10, x13, x11
    xor    x28, x23, x17
    srli   x28, x21, 12
    slti   x8, x10, 1252
    sltu   x31, x4, x3
    sra    x2, x10, x14
    beq    x19, x18, fwd_lbl_16
    addi  x1, x1, 1
fwd_lbl_16:
    bge    x9, x4, fwd_lbl_17
    addi  x1, x1, 1
fwd_lbl_17:
    sub    x14, x1, x18
    andi   x31, x25, -1812
    srai   x22, x14, 27
    slt    x27, x30, x22
    sub    x23, x31, x16
    slt    x28, x9, x14
    xori   x28, x22, 782
    or     x27, x12, x13
    sltiu  x11, x19, -30
    srli   x25, x20, 23
    bge    x9, x9, fwd_lbl_18
    addi  x1, x1, 1
fwd_lbl_18:
    sltiu  x9, x28, 349
    sltiu  x27, x16, 1159
    add    x7, x23, x4
    add    x31, x31, x17
    sll    x22, x25, x15
    and    x20, x31, x7
    sh     x3, 580(s0)
    slti   x7, x3, -408
    add    x18, x7, x21
    srli   x22, x25, 2
    bne    x9, x17, fwd_lbl_19
    addi  x1, x1, 1
fwd_lbl_19:
    xori   x27, x18, 2024
    sra    x8, x3, x15
    lw     x16, 716(s0)
    addi  x16, x16, 1
    ori    x22, x15, -1058
    /* Program completion marker */
    li    t0, 0x10008000
    li    t1, 0x1
    sw    t1, 0(t0)
loop_end:
    j     loop_end
