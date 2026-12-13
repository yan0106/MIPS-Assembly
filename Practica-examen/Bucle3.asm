# 3. Contar los múltiplos de k entre A y B, ambos inclusive: (1, 10, 3) ? 3, (3, 9, 3) ? 3.

.data

.text
main:
	# $a0: A
	li $a0, 3
	# $a1: B
	li $a1, 9
	# $a2: k
	li $a2, 3
	
	# llamar a multiplos
	jal multiplos
	
	# salir
	li $v0, 10
	syscall

# Subrutina: multiplos (hoja)
# Propósito: contar los múltiplos de k entre A y B, ambos inclusive
# Entrada: $a0: A ; $a1: B ; $a2: k
# Salida: $v0: resultado

multiplos:
	# va de A a B, ambos inclusive
	# $a0: i (A)
	# contador
	li $t2, 0
bucle:
	# si i > B
	bgt $a0, $a1, fin_bucle	
	div $a0, $a2		# n / k
	mfhi $t1		# resto
	beqz $t1, es_multiplo	# resto 0 -> n es multiplo de k
siguiente:		
	addi $a0, $a0, 1
	j bucle	
es_multiplo:
	addi $t2, $t2, 1
	j siguiente
fin_bucle:
	move $v0, $t2
	jr $ra	
				
	
		