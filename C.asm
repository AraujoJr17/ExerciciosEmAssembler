; C
; dados das Variáveis
varA: DB 4
varB: DB 2
varC: DB 0

inicio:
	MOV A, [varA]; carrega varA no registrador A
	ADD A, [varB]; A += varB;
	MUL 2; multiplica por 2
	MOV [varC], A; armazena o resultado em varC
	HLT; fim