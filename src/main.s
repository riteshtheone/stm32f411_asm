.syntax unified
.cpu cortex-m4
.thumb

.include "inc/regs.inc"

.global main


.thumb_func
main:
    bl led_init         @ initialize GPIO for LED
    bl systick_init     @ initialize SysTick timer
    bl uart1_init       @ initialize UART1

loop_main:
    bl systick_poll   @ Poll SysTick and increment ms_counter
    bl led_blink      @ LED blink task (every 500ms)
    bl uart1_greet    @ UART greet task (every 1000ms)
    bl uart1_echo     @ UART echo task (non-blocking)

    b loop_main       @ Repeat main loop

