#include <stdint.h>

/* Lands in .data -> gets a Flash LMA (_sidata) AND an SRAM VMA (_sdata) */
uint32_t initialized_var = 0xDEADBEEF;

/* Lands in .bss -> reserves SRAM (_sbss) with zero Flash footprint */
uint32_t uninitialized_var;

int main(void) {
    uninitialized_var = initialized_var;
    while (1) {}
}