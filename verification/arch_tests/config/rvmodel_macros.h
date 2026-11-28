#ifndef _RVMODEL_MACROS_H_
#define _RVMODEL_MACROS_H_

// Test initiation macro
#define RVMODEL_BOOT \
    .section .text.init; \
    .globl _start; \
    _start: \
        la sp, _stack_top;

// Data section alignment
#define RVMODEL_DATA_BEGIN \
    .section .data; \
    .align 4;

#define RVMODEL_DATA_END

// Signature section markers
#define RVMODEL_SIG_BEGIN \
    .section .data.signature; \
    .globl rvtest_sig_begin; \
    rvtest_sig_begin:

#define RVMODEL_SIG_END \
    .globl rvtest_sig_end; \
    rvtest_sig_end:

// Test termination macro: writes signature addresses to host communication area or loops
#define RVMODEL_HALT \
    la t0, rvtest_sig_begin; \
    la t1, rvtest_sig_end; \
    la t2, _tohost; \
    sw t0, 0(t2); \
    sw t1, 4(t2); \
    li t3, 1; \
    sw t3, 8(t2); \
    1: j 1b;

// Error/fail handler
#define RVMODEL_FAIL \
    la t2, _tohost; \
    li t3, 2; \
    sw t3, 8(t2); \
    1: j 1b;

#endif // _RVMODEL_MACROS_H_
