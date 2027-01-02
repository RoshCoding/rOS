%ifndef CONSTANTS_INC
%define CONSTANTS_INC

STAGE2_SECTORS			EQU 16
E820_MAP_ADDR			EQU 0x1000
E820_HEADER_ADDR		EQU 0x0FF0
E820_ENTRY_SIZE			EQU 24
E820_MAGIC			EQU 'rOSb'
E820_MAX_ENTRIES		EQU 128

struc e820_header
    .magic		resd 1		; Offset = +0
    .version		resw 1		; Offset = +4
    .boot_drive		resb 1		; Offset = +6
    .flags		resb 1		; Offset = +7	; bit 0 = A20 verified?
    .count		resw 1		; Offset = +8
    .entry_size		resw 1		; Offset = +10
    .entries_addr	resd 1		; Offset = +12
    .padding		resd 3		; Offset = +16
    .entries		resb 1		; Offset = +32
endstruc

PM_STACK_TOP			EQU 0X90000

VGA_BASE			EQU 0xB8000
VGA_COLUMNS			EQU 80
VGA_ROWS			EQU 25
VGA_ATTR 			EQU 0x0F


%endif
