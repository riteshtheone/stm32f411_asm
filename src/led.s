.syntax unified
.cpu cortex-m4
.thumb

.include "inc/regs.inc"

.global led_init
.global led_blink


.thumb_func
led_init:
    @ ------------------------------
    @ Enable GPIOC peripheral clock
    @ ------------------------------
    ldr r1, =RCC_AHB1ENR      @ load address of RCC AHB1 peripheral clock register
    ldr r2, [r1]              @ read current value
    orr r2, r2, #(0b1 << 2)   @ set bit 2 (GPIOCEN) to enable GPIOC
    str r2, [r1]              @ write back

    @ -------------------------
    @ Configure PC13 as output
    @ -------------------------
    ldr r1, =GPIOC_MODER          @ load GPIOC mode register
    ldr r2, [r1]                  @ read current mode
    bic r2, r2, #(0b11 << (13*2)) @ clear mode bits for PC13
    orr r2, r2, #(0b01 << (13*2)) @ set mode to 01 = General Purpose Output
    str r2, [r1]                  @ write back

    bx lr                         @ return


.thumb_func
led_blink:
    @ -------------------
    @ Toggle PC13 output
    @ -------------------
    ldr r1, =GPIOC_ODR        @ load GPIOC output data register
    ldr r2, [r1]              @ read current output value
    eor r2, r2, #(0b1 << 13)  @ toggle PC13 bit
    str r2, [r1]              @ write back

    bx lr                     @ return
