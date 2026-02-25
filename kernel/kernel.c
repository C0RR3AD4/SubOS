// kernel/kernel.c
void kmain(void) {
    volatile char* video = (volatile char*)0xB8000;

    const char* msg = "SubOS: Iniciado";
    for (int i = 0; msg[i] != 0; i++) {
        video[i * 2] = msg[i];
        video[i * 2 + 1] = 0x0F; // blanco sobre negro
    }

    while (1) {
        __asm__ __volatile__("hlt");
    }
}