@ uart baud rate
.equ BAUD, 115200

@SystemCoreClock
.equ SystemCoreClock, 16000000

@SysTick
.equ SysTick,       0xE000E010
.equ SysTick_CTRL,  SysTick + 0x00
.equ SysTick_LOAD,  SysTick + 0x04
.equ SysTick_VAL,   SysTick + 0x08
.equ SysTick_CALIB, SysTick + 0x0C

@RCC
.equ RCC_BASE,    0x40023800
.equ RCC_AHB1ENR, RCC_BASE + 0x30
.equ RCC_APB2ENR, RCC_BASE + 0x44

@GPIOA
.equ GPIOA_BASE,  0x40020000
.equ GPIOA_MODER, GPIOA_BASE + 0x00
.equ GPIOA_AFRH,  GPIOA_BASE + 0x24

@GPIOC
.equ GPIOC_BASE,  0x40020800
.equ GPIOC_MODER, GPIOC_BASE + 0x00
.equ GPIOC_ODR,   GPIOC_BASE + 0x14

@USART1
.equ USART1_BASE,  0x40011000
.equ USART1_SR,   USART1_BASE + 0x00
.equ USART1_DR,   USART1_BASE + 0x04
.equ USART1_BRR,  USART1_BASE + 0x08
.equ USART1_CR1,  USART1_BASE + 0x0C

