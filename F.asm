; F
; dados das variáveis
MOV A, 4
MOV B, 2
MOV C, 0
MOV D, 0
        
inicio:    
    CMP D, 5 ; compara D com 5
    JNC fim ; se D >= 5 → fim
	JMP for ; pula pro for

for:
	MOV A, 4
	MOV B, 2
    ADD A, B ; A = A + B
    ADD C, A ; C += A
    INC D; D++
    JMP inicio; volta pro inicio

fim:
    HLT; fim