#include <stdio.h>
#include <stdint.h>

// 1. Memory Sections Demonstration
int32_t global_initialized = 42;      // .data section
int32_t global_uninitialized;         // .bss section
const int32_t global_rodata = 100;    // .rodata section

// 2. Struct Padding & Alignment Demonstration
typedef struct {
    uint8_t  flag;     // 1 byte
    uint32_t count;    // 4 bytes
    uint8_t  status;   // 1 byte
} UnpaddedStruct;      // Padded by compiler to 12 bytes

typedef struct __attribute__((packed)) {
    uint8_t  flag;     // 1 byte
    uint32_t count;    // 4 bytes
    uint8_t  status;   // 1 byte
} PackedStruct;        // Exactly 6 bytes

// 3. Volatile Register Side-Effect Simulation
void simulate_hardware_poll(volatile uint32_t *reg) {
    while (*reg == 0) {
        // Compiler MUST generate LDR instruction on every loop iteration
        // when *reg is volatile. Without volatile, compiler optimizes loop to infinite.
    }
}

// 4. Stack Frame Demonstration
int32_t calculate_sum(int32_t a, int32_t b) {
    int32_t local_var = a + b; // Stack allocation
    return local_var;
}

int main(void) {
    int32_t stack_var = 10; // Stack allocation

    printf("=== MEMORY SECTIONS ===\n");
    printf(".data  (initialized global) : %p\n", (void*)&global_initialized);
    printf(".bss   (uninitialized)     : %p\n", (void*)&global_uninitialized);
    printf(".rodata (read-only)        : %p\n", (void*)&global_rodata);
    printf("Stack  (local main)        : %p\n", (void*)&stack_var);

    printf("\n=== STRUCT PADDING & ALIGNMENT ===\n");
    printf("Size of UnpaddedStruct     : %zu bytes (Padding added)\n", sizeof(UnpaddedStruct));
    printf("Size of PackedStruct       : %zu bytes (__attribute__((packed)))\n", sizeof(PackedStruct));

    int32_t result = calculate_sum(global_initialized, stack_var);
    printf("\nCalculation Result: %d\n", result);

    return 0;
}
