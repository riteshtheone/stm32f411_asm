.syntax unified
.cpu cortex-m4
.thumb

@rodata
.global uart_msg

@data
.global led_delay
.global uart_delay

@bss
.global ms_counter
.global led_counter
.global uart_counter

.section .rodata
uart_msg:
    .asciz "Hello from stm32\n"

.section .data
led_delay:
    .word 500
uart_delay:
    .word 1000

.section .bss
ms_counter:
    .space 4
led_counter:
    .space 4
uart_counter:
    .space 4

