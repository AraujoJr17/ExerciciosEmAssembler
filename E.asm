; E
; dados das VariáveisDados
varA:   DB 4
varB:   DB 2
MOV C, 0
varD:   DB 0

inicio:
    MOV D, [varD] ; carrega D
    CMP D, 5 ;compara se D < 5
    JNC fim ; se D >= 5 → fim
	JMP while ; pula pro while
        
while:
    MOV A, [varA]; A = 4
    ADD A, [varB]; A = A + B = 6
    ADD C, A; C += 6
    INC [varD]; incrementa +1 no varD
    JMP inicio; volta pro inicio

fim:
    HLT; fim

;so funcionou assim, o varC nao pega
; E
; dados das VariáveisDados
;MOV A, 4
;MOV B,2
;MOV C, 0
;MOV D, 0

;inicio:
;    CMP D, 5 ;compara se D < 5
;    JNC fim ; se D >= 5 → fim
;    JMP while ; pula pro while
        
;while:
    ; A = 4
;    ADD A, B; A = A + B = 6
;    ADD C, A; C += 6
;    INC D; incrementa +1 no D
;    JMP inicio; volta pro inicio

;fim:

;    HLT; fim