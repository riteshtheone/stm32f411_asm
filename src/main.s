.syntax unified
.cpu cortex-m4
.thumb

.include "inc/regs.inc"

.global main


.thumb_func
main:
    @ -----------------------
    @ Initialize peripherals
    @ -----------------------
    bl led_init         @ initialize GPIO for LED
    bl systick_init     @ initialize SysTick timer
    bl uart1_init       @ initialize UART1

    @ ------------------------------------------
    @ Initialize software counters in registers
    @ ------------------------------------------
    mov r4, #0          @ r4 = ms_counter (counts milliseconds)
    mov r5, #0          @ r5 = last LED toggle time (for 500ms blink)
    mov r6, #0          @ r6 = last UART task time (not used in this snippet)

loop_main:
    @ --------------------------------------
    @ Poll SysTick and increment ms_counter
    @ --------------------------------------
    bl systick_poll

    @ -----------------------------
    @ LED blink task (every 500ms)
    @ -----------------------------
    sub r1, r4, r5       @ calculate elapsed time since last LED toggle
    cmp r1, #500
    blt skip_led         @ skip LED if less than 500ms elapsed

    mov r5, r4           @ update last LED toggle time
    bl led_blink         @ toggle LED
skip_led:

    @ ------------------------------
    @ UART echo task (non-blocking)
    @ ------------------------------
    bl uart1_echo

    @ -----------------
    @ Repeat main loop
    @ -----------------
    b loop_main
