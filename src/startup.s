.syntax unified
.cpu cortex-m4
.thumb

.global reset_handler


.thumb_func
reset_handler:
    @ ----------------------------------
    @ Reset Handler
    @ ----------------------------------
    bl main            @ jump to main program
    b .                @ stay here forever if main returns


.section .isr_vector
isr_vector:
    @ ----------------------------------
    @ Interrupt Vector Table
    @ ----------------------------------
    .word 0x20020000       @ Initial stack pointer (top of SRAM)
    .word reset_handler    @ Reset handler
