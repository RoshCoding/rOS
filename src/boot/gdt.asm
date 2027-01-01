bits 16

%ifndef GDT_INC
%define GDT_INC

align 8, db 0

gdt_start:
    dq 0

gdt_code:
    dw 0xFFFF	; limit byte 0-1 (bits 0-15)
    dw 0x0000	; base byte 2-3 (bits 0-15)
    db 0x00	; base byte 4 (bits 16-23)
    db 0x9A	; access byte
    db 0xCF	; byte 6 --> flags high, limit (bits 16-19) low
    db 0x00	; base byte 7 (bits 24-31)


gdt_data:
    dw 0xFFFF	; limit byte 0-1 (bits 0-15)
    dw 0x0000	; base byte 2-3 (bits 0-15)
    db 0x00	; base byte 4 (bits 16-23)
    db 0x92	; access byte
    db 0xCF	; byte 6 --> flags high, limit (bits 16-19) low
    db 0x00	; base byte 7 (bits 24-31)

gdt_end:

gdt_descriptor:
    dw gdt_end - gdt_start - 1
    dd gdt_start

CODE_SEG equ gdt_code - gdt_start
DATA_SET equ gdt_data - gdt_start

%endif
