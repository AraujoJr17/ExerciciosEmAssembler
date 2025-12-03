; H
JMP inicio; pula pro inicio
vetorA: DB 11; vetorA1 
	    DB 22; vetorA2
	    DB 33; vetorA3
enderA: DB 0; A[i]

vetorB: DB 44; vetorB1
	    DB 55; vetorB2
	    DB 66; vetorB3
enderB: DB 0; B[i]

vetorC: DB 0; vetorC1
	    DB 0; vetorC2
	    DB 0; vetorC3
enderC: DB 0; C[i]

inicio:
	Mov D, 0; D[0]
	MOV B, vetorA; B recebe o vetorA
	MOV [enderA], B; salva b no enderA
	
	MOV B, vetorB; B recebe o vetorB1
	MOV [enderB], B; salva b no enderB

	MOV B, vetorC; B recebe o vetorC
	MOV [enderC], B; salva b no enderC

for_cond:
	CMP D, 3; compara D com 3
	JNC fim; se D >= 3
	JMP loop; se a flag Z continuar FALSE, pula para o loop


loop:
	MOV B, [enderA]; B recebe vetorA[i]
	MOV A, [B]; A recebe A[i]

    MOv B, [enderB]; B recebe atual B
	MOV C, [B]; C recebe B[i]
	
    ADD A, C; A = A[i] + B[i]

    MOV B, [enderC]; B recebe enderC
    MOV [B], A; C[i] recebe o A

	INC D; D++
	
    MOV B, [enderA]; B recebe enderA
	INC B; B++
	MOV [enderA], B; enderA recebe B
	
	
	MOV B, [enderB]; B recebe enderB
	INC B; B++
	MOV [enderB], B; enderB recebe B

	
	MOV B, [enderC]; B recebe enderC
	INC B; B++
	MOV [enderC], B; enderC recebe B

	JMP for_cond; volta pro for_cond
fim:
	HLT