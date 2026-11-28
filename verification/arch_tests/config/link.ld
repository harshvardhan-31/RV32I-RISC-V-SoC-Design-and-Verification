/* Linker script for RV32I SoC Architectural Testing */
OUTPUT_ARCH("riscv")
ENTRY(_start)

MEMORY
{
    /* 64 KiB Instruction Memory mapped at 0x00000000 */
    IMEM (rx)  : ORIGIN = 0x00000000, LENGTH = 64K
    /* 64 KiB Data Memory mapped at 0x10000000 */
    DMEM (rwx) : ORIGIN = 0x10000000, LENGTH = 64K
}

SECTIONS
{
    .text : {
        . = ALIGN(4);
        *(.text.init)
        *(.text .text.*)
        . = ALIGN(4);
        _etext = .;
    } > IMEM

    .rodata : {
        . = ALIGN(4);
        *(.rodata .rodata.*)
        . = ALIGN(4);
    } > DMEM

    .data : {
        . = ALIGN(4);
        *(.data .data.*)
        *(.sdata .sdata.*)
        . = ALIGN(4);
        _edata = .;
    } > DMEM

    .data.signature : {
        . = ALIGN(4);
        rvtest_sig_begin = .;
        *(.data.signature)
        rvtest_sig_end = .;
        . = ALIGN(4);
    } > DMEM

    .bss : {
        . = ALIGN(4);
        _bss_start = .;
        *(.bss .bss.*)
        *(.sbss .sbss.*)
        . = ALIGN(4);
        _bss_end = .;
    } > DMEM

    .tohost : {
        . = ALIGN(4);
        _tohost = .;
        . += 16;
    } > DMEM

    .stack (NOLOAD) : {
        . = ALIGN(16);
        . += 0x1000;
        _stack_top = .;
    } > DMEM
}
