; F
; dados das variáveis
varA:   DB 4
varB:   DB 2
varC:   DB 0
varD:   DB 0
        
inicio:
    MOV D, [varD] ; carrega D
    CMP D, 5 ; compara D com 5
    JNC fim ; se D >= 5 → fim
	JMP for ; pula pro for

for:
        MOV A, [varA] ; A = 4
        ADD A, [varB] ; A = A + B
        ADD [varC], A ; C += A
        INC [varD]; incrementa +1 no varD
        JMP inicio; volta pro inicio

fim:
    HLT; fim


; F
; dados das variáveis
;MOV A, 4
;MOV B, 2
;MOV C, 0
;MOV D, 0
        
;inicio:    
;    CMP D, 5 ; compara D com 5
;    JNC fim ; se D >= 5 → fim
;	JMP for ; pula pro for

;for:
;	MOV A, 4
;	MOV B, 2
;   ADD A, B ; A = A + B
;   ADD C, A ; C += A
;   INC D; incrementa +1 no D
;   JMP inicio; volta pro inicio

;fim:
;    HLT; fim