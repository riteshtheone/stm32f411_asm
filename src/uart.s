.syntax unified
.cpu cortex-m4
.thumb

.include "inc/regs.inc"

.global uart1_init
.global uart1_send
.global uart1_send_str
.global uart1_echo
.global uart1_greet


.thumb_func
uart1_init:
    @ -----------------------------------------
    @ Enable GPIOA clock (for PA9 TX, PA10 RX)
    @ -----------------------------------------
    ldr r1, =RCC_AHB1ENR
    ldr r2, [r1]
    orr r2, r2, #(0b1 << 0)   @ set bit 0 = GPIOAEN
    str r2, [r1]

    @ --------------------
    @ Enable USART1 clock
    @ --------------------
    ldr r1, =RCC_APB2ENR
    ldr r2, [r1]
    orr r2, r2, #(0b1 << 4)   @ set bit 4 = USART1EN
    str r2, [r1]

    @ ------------------------------------------------------------
    @ Configure PA9 (TX) and PA10 (RX) to alternate function mode
    @ ------------------------------------------------------------
    ldr r1, =GPIOA_MODER
    ldr r2, [r1]

    bic r2, r2, #(0b11 << (9*2))   @ clear mode bits for PA9
    bic r2, r2, #(0b11 << (10*2))  @ clear mode bits for PA10

    orr r2, r2, #(0b10 << (9*2))   @ 10 = alternate function mode for PA9
    orr r2, r2, #(0b10 << (10*2))  @ 10 = alternate function mode for PA10
    str r2, [r1]

    @ -----------------------------------------------------
    @ Set alternate function AF7 (USART1) for PA9 and PA10
    @ -----------------------------------------------------
    ldr r1, =GPIOA_AFRH
    ldr r2, [r1]

    bic r2, r2, #(0b1111 << (4*(9-8)))   @ clear AF bits for PA9
    bic r2, r2, #(0b1111 << (4*(10-8)))  @ clear AF bits for PA10

    orr r2, r2, #(7 << (4*(9-8)))        @ AF7 for PA9
    orr r2, r2, #(7 << (4*(10-8)))       @ AF7 for PA10
    str r2, [r1]

    @ ---------------------------------------------------------
    @ Configure USART1 baud rate = 115200 @ 16MHz
    @ BRR = DIV_Mantissa << 4 | DIV_Fraction
    @ 16MHz / (16 * 115200) = 8.68 -> Mantissa=8, Fraction=11
    @ ---------------------------------------------------------
    ldr r1, =USART1_BRR
    mov r2, #(8 << 4) | 11
    str r2, [r1]

    @ ---------------------------------------
    @ Enable USART1 transmitter and receiver
    @ ---------------------------------------
    ldr r1, =USART1_CR1
    mov r2, #(1<<13)|(1<<3)|(1<<2)  @ UE=1, TE=1, RE=1
    str r2, [r1]

    bx lr                           @ return


.thumb_func
uart1_send:
    ldr r1, =USART1_SR
    ldr r2, =USART1_DR

wait_txe:
    ldr r3, [r1]
    tst r3, #(1 << 7)  @ TXE=1?
    beq wait_txe       @ wait if transmit data register not empty
    strb r0, [r2]      @ send byte from r0

    bx lr              @ return


.thumb_func
uart1_send_str:
    ldr r0, =uart_msg

    ldr r1, =USART1_SR
    ldr r2, =USART1_DR

loop:
    ldrb r3, [r0], #1
    cbz r3, done

wait:
    ldr r4, [r1]
    tst r4, #(1<<7)
    beq wait

    strb r3, [r2]
    b loop
done:

    bx lr


.thumb_func
uart1_greet:
    push {lr}

    ldr r0, =uart_delay   @ uart_delay
    ldr r0, [r0]

    ldr r1, =ms_counter   @ ms_counter
    ldr r1, [r1]

    ldr r2, =uart_counter @ uart_counter
    ldr r3, [r2]


    sub r3, r1, r3    @ last_greet = ms_counter - uart_counter
    cmp r3, r0
    blt skip_greet

    str r1, [r2]
    bl uart1_send_str
skip_greet:

    pop {lr}
    bx lr


.thumb_func
uart1_echo:
    push {lr}

    ldr r1, =USART1_SR
    ldr r2, =USART1_DR

    ldr r3, [r1]
    tst r3, #(1 << 5)   @ RXNE = 1 ?
    beq exit_echo       @ no data → return

    ldrb r0, [r2]       @ read received byte
    bl uart1_send
exit_echo:

    pop {lr}
    bx lr               @ return


