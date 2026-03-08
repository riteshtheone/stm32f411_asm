ENTRY(reset_handler)

MEMORY
{
   flash (xr) : ORIGIN = 0x08000000, LENGTH = 512K
   ram   (xrw): ORIGIN = 0x20000000, LENGTH = 128K
}

SECTIONS
{
   .text :
   {
      KEEP(*(.isr_vector))
      *(.text*)
   } > flash
}
