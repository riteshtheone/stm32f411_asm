ENTRY(reset_handler)

MEMORY {
   flash (xr) : ORIGIN = 0x08000000, LENGTH = 512K
   ram   (xrw): ORIGIN = 0x20000000, LENGTH = 128K
}

_estack = ORIGIN(ram) + LENGTH(ram);

SECTIONS {
    .isr_vector : {
        KEEP(*(.isr_vector))
    } > flash

    .text : {
        . = ALIGN(4);
        *(.text)
        . = ALIGN(4);
    } > flash

    .rodata : {
        . = ALIGN(4);
        *(.rodata)
        . = ALIGN(4);
    } > flash

    _sidata = LOADADDR(.data);

    .data : {
        . = ALIGN(4);
        _sdata = .;
        *(.data)
        . = ALIGN(4);
        _edata = .;
    } > ram AT> flash

    .bss : {
        . = ALIGN(4);
        _sbss = .;
        *(.bss)
        . = ALIGN(4);
        _ebss = .;
    } > ram
}

