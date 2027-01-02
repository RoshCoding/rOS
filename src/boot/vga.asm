bits 32

%ifndef vga_inc
%define vga_inc

%include "src/boot/constants.inc"

vga_clear:
    mov edi, VGA_BASE
    mov ecx, 2000
    mov ax, 0x0F20		; color high, character low = space
    rep stosw

    ret


; esi = String, edi = VGA_BASE, ah = color
print_str_real:
    mov bh, 0x00
    ; We assume that esi, edi, and ah have all been set before the function is called

.print:
    lodsb
    cmp al, 0x00
    je .done
    stosw
    jmp .print
    
.done:
    ret


vga_puts:
    push esi

.print:
    lodsb
    cmp al, 0x00
    je .done
    call vga_putc
    jmp .print

.done:
    pop esi
    ret


vga_putc:	; Character in al
    pushad
    cmp al, 0x0A
    je .newline
    imul ebx, [vga_row], 80
    add ebx, [vga_column]
    mov ah, VGA_ATTR
    mov [VGA_BASE + ebx * 2], ax
    inc dword [vga_column]
    cmp dword [vga_column], 80
    jne .check_if_full

.newline:
    mov dword [vga_column], 0
    inc dword [vga_row]

.check_if_full:
    cmp dword [vga_row], 25
    jne .done
    call vga_clear
    mov dword [vga_row], 0

.done:
    popad
    ret


print_hex32:
    ; Value starts in eax
    mov edx, eax
    mov ecx, 8

.loop:
    rol edx, 4
    mov al, dl
    and al, 0x0F
    call hex_convert
    call vga_putc
    dec ecx
    jnz .loop

.done:
    ret
    

hex_convert:
    ; Assuming value in al
    cmp al, 10
    jb .digit
    add al, 'A' - 10
    jmp .done

.digit:
   add al, '0' 

.done:
    ret


vga_row:	dd 0
vga_column:	dd 0

%endif
