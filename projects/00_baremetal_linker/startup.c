#include <stdint.h>

extern int main(void);
extern uint32_t _estack;

void Reset_Handler(void) {
    main();
    while (1) {}
}

__attribute__((section(".isr_vector")))
void (* const g_pfnVectors[])(void) = {
    (void (*)(void))((uintptr_t)&_estack),
    Reset_Handler
};