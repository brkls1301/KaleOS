org 0x7C00 ; bios loads bootloader to the 0x7C00
bits 16 ; 16 bit mode

start:
    jmp _halt
    

_halt:
    hlt




times 510 - ($-$$) db 0
dw 0xAA55