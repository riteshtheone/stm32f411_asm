.syntax unified
.cpu cortex-m4
.thumb

.include "inc/regs.inc"

.global systick_init
.global systick_poll
.global delay_ms


.thumb_func
systick_init:
    @ -------------------------------
    @ Configure SysTick for 1ms tick
    @ -------------------------------
    ldr r1, =SysTick_LOAD
    ldr r2, =SystemCoreClock / 1000 - 1   @ set reload value for 1ms interval
    str r2, [r1]

    @ Clear current SysTick counter
    ldr r1, =SysTick_VAL
    mov r2, #0
    str r2, [r1]

    @ Enable SysTick: CLKSOURCE = CPU, ENABLE = 1, TICKINT = 0 (polling)
    ldr r1, =SysTick_CTRL
    mov r2, #0b101                  @ ENABLE=1, TICKINT=0, CLKSOURCE=1
    str r2, [r1]

    bx lr


.thumb_func
delay_ms:
    @ ----------
    @ Delay 1ms
    @ ----------
    ldr r1, =SysTick_VAL
    mov r2, #0
    str r2, [r1]                    @ clear current SysTick value

    ldr r1, =SysTick_CTRL
wait_systick:
    ldr r2, [r1]
    tst r2, #(1 << 16)              @ check COUNTFLAG
    beq wait_systick                @ wait until SysTick counted down

    subs r0, r0, #1                 @ decrement millisecond counter
    bne delay_ms                    @ repeat if more ms required

    bx lr


.thumb_func
systick_poll:
    @ -----------------------------------------
    @ Poll SysTick to increment ms_counter(r4)
    @ -----------------------------------------
    ldr r1, =SysTick_CTRL
    ldr r2, [r1]

    tst r2, #(1 << 16)              @ check COUNTFLAG
    beq poll_exit                   @ exit if not yet elapsed

    ldr r1, =ms_counter             @ ms_counter addr
    ldr r2, [r1]                    @ ms_counter
    add r2, r2, #1                  @ increment ms_counter
    str r2, [r1]                    @ store ms_counter

poll_exit:
    bx lr

