.syntax unified
.cpu cortex-m4
.thumb

.global reset_handler


.thumb_func
reset_handler:
    @ ------------------------------
    @ Copy .data from flash to RAM
    @ ------------------------------
    ldr r0, =_sidata
    ldr r1, =_sdata
    ldr r2, =_edata
    b loop_copy_data

copy_data:
    ldr r3, [r0], #4
    str r3, [r1], #4

loop_copy_data:
    cmp r1, r2
    bcc copy_data

    @ ------------------------------
    @ Fill 0s in .bss section
    @ ------------------------------
    ldr r1, =_sbss
    ldr r2, =_ebss
    mov r3, #0
    b loop_fill_bss

fill_bss:
    str r3, [r1], #4

loop_fill_bss:
    cmp r1, r2
    bcc fill_bss

    bl main            @ jump to main program
    b .                @ stay here forever if main returns


.section .isr_vector, "a", %progbits
isr_vector:
    @ ----------------------------------
    @ Interrupt Vector Table
    @ ----------------------------------
    .word _estack       @ Initial stack pointer (top of SRAM)
    .word reset_handler @ Reset handler

