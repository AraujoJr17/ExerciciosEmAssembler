; G
; dados das variáveis
varA:   DB 0
varB:   DB 0
varC:   DB 0
varD:   DB 0

inicio:
    MOV D, [varD]       ; D = varD
    CMP D, 10           ; D < 10 
    JNC fim             ; se D >= 10 → fim
    JMP if; pula pro  if

if: 
    CMP D, 5; compara D com 5
    JNC else; se D >= 5 → else

; if varA++
    INC [varA]; incrementa +1 no varA
    JMP soma; pula para soma

else:
; else varB++
    INC [varB]; incrementa +1 no varB 
    JMP soma; pula para soma

soma:
        MOV A, [varA]; A = varA
        MOV B, [varB]; B = varB
        MOV C, [varC]; C = varC
        ADD C, A; C += A
        ADD C, B; C += B
        
        INC [varD]; incrementa +1 no varD

        JMP inicio; fim

fim:
        HLT; fim

;G
; dados das variáveis
;MOV A, 0
;MOV B, 0
;MOV C, 0
;MOV D, 0

;inicio:
;    CMP D, 10           ; D < 10 
;    JNC fim             ; se D >= 10 → fim
;    JMP if; pula pro  if

;if: 
;    CMP D, 5; compara D com 5
;    JNC else; se D >= 5 → else
;    JMP if_A; pula pro if_A

;if_A:
;    INC A; incrementa +1 no A
;    JMP soma; pula para soma

;else:
;    INC B; incrementa +1 no B 
;    JMP soma; pula para soma

;soma:
;    ADD C, B; C += B
;    ADD C, A; C += A
;    INC D; incrementa +1 no D

;    JMP inicio; fim

;fim:
;        HLT; fim