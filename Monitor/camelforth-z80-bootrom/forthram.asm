        org     0C000h
        jp      main_code_start

last_key        equ     83FEh
call_stack_save equ     83FCh
txbyte          equ     8081h

FEMIT:  push    bc
        push    de
        push    hl
        push    ix
        push    iy
        ld      (txbyte),a
        call    0030h
        pop     iy
        pop     ix
        pop     hl
        pop     de
        pop     bc
        ret

FKEY:   push    bc
        push    de
        push    hl
        push    ix
        push    iy
        call    0037h
        pop     iy
        pop     ix
        pop     hl
        pop     de
        pop     bc
        ret

FKEYQ:  xor     a
        ret

        include camel80z.asm
