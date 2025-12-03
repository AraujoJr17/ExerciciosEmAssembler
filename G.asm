;G
; dados das variáveis
MOV A, 0
MOV B, 0
MOV C, 0
MOV D, 0

inicio:
    CMP D, 10; D < 10 
    JNC fim; se D >= 10 
    JMP if; pula pro  if

if: 
    CMP D, 5; compara D com 5
    JNC else; se D >= 5
    JMP if_A; pula pro if_A

if_A:
    INC A; A++
    JMP soma; pula para soma

else:
    INC B; B++ 
    JMP soma; pula para soma

soma:
    ADD C, B; C += B
    ADD C, A; C += A
    INC D; D++
    JMP inicio; fim

fim:
    HLT; fim