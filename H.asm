; H
; dados das variáveis
A0: DB 1; A posição 1
A1: DB 2; A posição 2
A2: DB 3; A posição 3

B0: DB 3; B posição 1
B1: DB 2; B posição 2
B2: DB 1; B posição 3

C0: DB 10; C posição 1
C1: DB 0; C posição 2
C2: DB 0; C posição 3

i: DB 0; i = 0

inicio:
    MOV A, [i]; carrega i
    CMP A, 3; i < 3 
    JNC fim; se i >= 3 → fim
    JMP for; pula pro for

for:
    MOV B, [A0 + A]; B = A[i]
    MOV C, [B0 + A]; C = B[i]
    ADD B, C; B = [i] + B[i]
    MOV [C0 + A], B; C[i] = resultado
    INC [i]; incrementa +1 no i
    JMP inicio, volta pro inicio

fim:
    HLT; fim