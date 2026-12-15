/*
    TI Stellaris LM3S6965 memory map. 
    256 KB Flash at 0x0000000
    64KB SRAM at 0x2000000
    and exports symbols _estack, _sdata, _edata , _sbss, _ebss
    for startup initialization
*/

/*
    Tells the linker that this is the first function executed by the CPU on Reset
    Prevents gcc from stripping this function as dead code since nobody calls it
*/
ENTRY(Reset_Handler)


/*
    Defines memory layout
*/
MEMORY
{
    FLASH (rx) : ORIGIN = 0x00000000, LENGTH = 256K
    SRAM (rwx) : ORIGIN = 0x20000000, LENGTH = 64K
}

/* Defines a symbol containing the very top of SRAM */
_estack = ORIGIN(SRAM) + LENGTH(SRAM);

/* Maps input sections from object files to FLASH and SRAM     
FLASH (0x00000000)                     SRAM (0x20000000)
┌──────────────────────┐ 0x00000000    ┌──────────────────────┐ 0x20000000
│ .isr_vector          │               │ .data (VMA)          │
├──────────────────────┤               │ (_sdata ... _edata)  │
│ .text (code)         │               ├──────────────────────┤
│ .rodata (strings)    │               │ .bss                 │
├──────────────────────┤               │ (_sbss ... _ebss)    │
│ .data (LMA: _sidata) │ ──copy at──►  ├──────────────────────┤
├──────────────────────┤    boot       │                      │
│ (unused Flash)       │               │   Free RAM / Heap    │
└──────────────────────┘ 0x00040000    │          ▲           │
                                       │          │ Stack     │
                                       └──────────┴───────────┘ 0x20010000 (_estack)
*/
SECTIONS
{
    .isr_vector :
    {
        . = ALIGN(4);
        KEEP(*(.isr_vector))
        . = ALIGN(4);
    } > FLASH

    .text :
    {
        . = ALIGN(4);
        *(.text*)
        *(.rodata*)
        . = ALIGN(4);
    } > FLASH

    .data : AT (ADDR(.text) + SIZEOF(.text))
    {
        . = ALIGN(4);
        _sidata = LOADADDR(.data);
        _sdata = .;
        *(.data*)
        . = ALIGN(4);
        _edata = .;
    } > SRAM

    .bss :
    {
        . = ALIGN(4);
        _sbss = .;
        *(.bss*)
        *(COMMON)
        . = ALIGN(4);
        _ebss = .;
    } > SRAM
}

