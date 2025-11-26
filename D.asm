; D
; dados das variáveis
varA: DB 4
varB: DB 2
varC: DB 2
varD: DB 0

inicio:
    MOV A, [varA]; A = varA
    ADD A, [varB]; A += varB 
    MUL 2; A = A * C 
    MOV [varD], A; D = 12
    HLT; fim


;so funcionou assim, o varC nao pega
; D
; dados das variáveis
;MOV A, 4
;MOV B, 2
:MOV C, 2
;MOV D, 0

;inicio:
;    ADD A, B; A = A + B 
;    MUL C; A = A * C 
;    MOV D, A; D = 12
;    HLT; fim