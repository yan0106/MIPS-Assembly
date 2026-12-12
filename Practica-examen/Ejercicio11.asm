# Arquitectura de las Computadoras I
# Numeros perfectos por fuerza bruta
#
# Introduccion:
# Un numero perfecto es un natural que es igual a la suma de sus divisores
# propios (los que lo dividen exactamente, excluyendo al propio numero). Por
# ejemplo, 6 es perfecto porque 1 + 2 + 3 = 6, y 28 tambien porque
# 1 + 2 + 4 + 7 + 14 = 28. La deteccion por fuerza bruta consiste en probar como
# divisor a cada numero desde 1 hasta n-1 y acumular los que dejan resto nulo.
#
# Consigna:
# Hacer un programa en assembly de MIPS R2000 que solicite dos enteros positivos
# P1 y P2 y encuentre todos los numeros perfectos entre ellos, ambos inclusive.
# Para ello debera solicitar en main ambos numeros, comprobar que el segundo sea
# estrictamente mayor que el primero, sino informar "Error: Intervalo no
# creciente", y terminar si cualquiera de ellos es 0. Luego debera llamar a una
# subrutina print_perfects que realizara una iteracion entre dichos numeros
# llamando a una subrutina is_perfect que devuelve 1 si el numero es perfecto y
# 0 si no lo es. En caso de serlo, print_perfects imprimira el numero seguido de
# un espacio.
#
# Ejemplo de ejecucion:
# Introduzca P1: 1
# Introduzca P2: 30
# 6 28
# Introduzca P1: 10
# Introduzca P2: 5
# Error: Intervalo no creciente
# Introduzca P1: 20
# Introduzca P2: 500
# 28 496
# Introduzca P1: 0
# Fin de programa

.data
P1:		.asciiz "Introduzca P1: "
P2:		.asciiz "Introduzca P2: "
msje_error:	.asciiz "Error: intervalo no creciente\n"
msje_fin:	.asciiz "Fin de programa"
espacio: 	.asciiz " "
salto:		.asciiz "\n"

.text
main:
	# li $a0, 1
	# li $a1, 30
	
	# solicitar P1
	la $a0, P1
	li $v0, 4
	syscall
	
	# leer entero P1
	li $v0, 5
	syscall
	move $t0, $v0
	
	# validar P1 > 0
	blez $t0, fin_main
	
	# solicitar P2
	la $a0, P2
	li $v0, 4
	syscall
	
	# leer entero P2
	li $v0, 5
	syscall
	move $t1, $v0
	
	# validar P2 > 0
	blez $t1, fin_main
	
	# validar rango P2 > P1
	ble $t1, $t0, error
	
	# cargar argumentos
	move $a0, $t0
	move $a1, $t1
	
	# llamar a print_perfects
	jal print_perfects
	
	# imprimir salto de linea
	la $a0, salto
	li $v0, 4
	syscall
	
	# repetir
	j main
	
error:	
	# imprimir msje_error
	la $a0, msje_error
	li $v0, 4
	syscall
	j main
	
fin_main:
	# imprimir msje_fin
	la $a0, msje_fin
	li $v0, 4
	syscall
	
	# salir
	li $v0, 10
	syscall


# Subrutina: print_perfects (no-hoja)

print_perfects:
	# stack
	addi $sp, $sp, -12	# P1 + P2 + $ra = 3 x 4 = 12
	sw $ra, 8($sp)
	sw $s0, 4($sp)
	sw $s1, 0($sp)
	
	move $s0, $a0		# $s0: i (arranca en P1)
	move $s1, $a1		# $s1: P2	
				
bucle_pp: 
	bgt $s0, $s1, fin_pp	# si i > P2, termina
	move $a0, $s0		# prepara argumentos
	jal is_perfect
	beqz $v0, siguiente_pp	# si no es perfecto, no imprime
	
	move $a0, $s0		# imprime i
	li $v0, 1
	syscall
	
	la $a0, espacio		# imprime un espacio
	li $v0, 4
	syscall

siguiente_pp:
	addi $s0, $s0, 1	# i = i + 1 (en ambos casos)
	j bucle_pp

fin_pp:	
	lw $s1, 0($sp)
	lw $s0, 4($sp)												
	lw $ra, 8($sp)
	addi $sp, $sp, 12
	jr $ra

# Subrutina: is_perfect (hoja)

is_perfect:
	addi $t0, $a0, -1	# $t0: d = n-1
	li $t1, 0		# para guardar el resto
	li $t2, 0		# sumador de divisores
bucle:	
	beqz $t0, fin_bucle	# si $t0 llega a 0, terminó de probar
	div $a0, $t0		# n / d, ej. 6/5
	mfhi $t1		# $t1: resto
	bnez $t1, siguiente	# si el resto no es 0, sigue con otro
	add $t2, $t2, $t0	# $t2: $t2 + d

siguiente:
	addi $t0, $t0, -1	# resta 1 a d
	j bucle
	
fin_bucle:	
	beq $t2, $a0, return1	# si $t2 = $a0, return1
	li $v0, 0
	jr $ra
			
return1:
	li $v0, 1
	jr $ra		
					