# 1. Contar los divisores de n, de 1 a n inclusive: 1 ? 1, 12 ? 6.

.data

.text
main:
	# cargar parámetro
	li $a0, 2
	
	# llamar a la subrutina
	jal divisores
	
	# salir
	li $v0, 10
	syscall

# Subrutina: divisores (hoja)
# Proposito: cuenta los divisores de n, de 1 a n inclusive
# Entrada: $a0: n
# Salida: $v0: cantidad de divisores
	
divisores:
	# va de 1 a n
	# $t0: i 
	li $t0, 1
	# contador
	li $t1, 0
bucle:
	# si i > n, llegó al fin
	bgt $t0, $a0, fin_bucle
	# n / i
	div $a0, $t0
	# cargar resto
	mfhi $t2
	# resto != 0, salta a siguiente
	bnez $t2, siguiente 
	# si resto == 0, sumo 1 al contador
	addi $t1, $t1, 1																			
siguiente:
	addi $t0, $t0, 1
	j bucle
fin_bucle:	
	move $v0, $t1
	jr $ra
	
	
	