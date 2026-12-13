# 4. Máximo de un vector con negativos: [-5, -2, -9] -> -2.

.data
vector:		.word -5, -2, -9

.text
main:
	# cargar argumentos
	la $a0, vector
	li $a1, 3		# tamaño del vector

	# llamar a maximo
	jal maximo
	
	# salir
	li $v0, 10
	syscall

# Subrutina: maximo (hoja)
# Proposito: recorre un vector para encontrar el numero mayor
# Entrada: $a0: puntero al vector ; $a1: tamaño del vector
# Salida: $v0: numero más grande encontrado

maximo:
	# $a0: puntero al primer elemento (i)
	# $a1: tamaño
	lw $t0, 0($a0)		# max = primer elemento
bucle: 	
	beqz $a1, fin_bucle
	lw $t1, 0($a0)		# lee el primer elemento
	bgt $t1, $t0, mayor	# si i > max, mayor
siguiente:
	addi $a0, $a0, 4	# avanza el puntero
	addi $a1, $a1, -1	# disminuye una vuelta el contador
	j bucle
mayor: 
	move $t0, $t1
	j siguiente
fin_bucle:
	move $v0, $t0
	jr $ra
	