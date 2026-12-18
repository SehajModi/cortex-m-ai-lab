#include <stdint.h>

void NMI_Handler(void) { for (;;); }

void HardFault_C(uint32_t *frame) {
    volatile uint32_t pc = frame[6];   // saved pc: where it crashed
    volatile uint32_t lr = frame[5];
    (void)pc;
    (void)lr;
    for (;;);
}

void HardFault_Handler(void) __attribute__((naked));
void HardFault_Handler(void) {
    __asm volatile (
        "tst lr, #4        \n"
        "ite eq            \n"
        "mrseq r0, msp     \n"
        "mrsne r0, psp     \n"
        "b HardFault_C     \n"
    );
}
