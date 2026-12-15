MEMORY

{
 FLASH (rx): ORIGIN = 0x08000000, LENGTH = 512k
 RAM (rwx): ORIGIN = 0x20000000, LENGTH = 96K
}

_estack = ORIGIN(RAM) + LENGTH(RAM);

SECTIONS
{
    .isr_vector : {
        KEEP(*(.isr_vector))     /*vector table arrives first*/
    } > FLASH

    .text : {
        *(.text*)                /* your code */
        *(.rodata*)              /* const data */
        . = ALIGN(4);            /*aligning for padding*/
    } > FLASH                    /*code and const both live in FLASH*/

    _sidata = LOADADDR(.data);   /* where .data's start values sit in Flash */

    .data : {
        _sdata = .;
        *(.data*)
        . = ALIGN(4);
        _edata = .;
    } > RAM AT> FLASH           /*data lives in RAM and initial values AT FLASH*/

    .bss : {
        _sbss = .;
        *(.bss*)
        *(COMMON)
        . = ALIGN(4);
        _ebss = .;
    } > RAM                    /*bss is zeroed out RAM*/
}
