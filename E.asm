; E
; dados das VariáveisDados
MOV A, 4
MOV B,2
MOV C, 0
MOV D, 0

inicio:
    CMP D, 5 ;compara se D < 5
    JNC fim ; se D >= 5
    JMP while ; pula pro while

while:
    ADD A, B; A = A + B = 6
    ADD C, A; C += 6
    INC D; D++
    JMP inicio; volta pro inicio

fim:

    HLT; fim