# Arquitectura de las Computadoras I
# Raiz digital con suma de digitos recursiva
#
# Introduccion:
# La suma de digitos de un entero positivo se define recursivamente: si n < 10
# es el propio n, y si no es (n mod 10) + sumdig(n / 10). La raiz digital se
# obtiene aplicando esa suma una y otra vez hasta que quede un solo digito.
# Por ejemplo, 9875 -> 29 -> 11 -> 2.
#
# Consigna:
# Hacer un programa en assembly de MIPS R2000 que solicite un entero positivo N
# y calcule su raiz digital mediante una subrutina raiz_digital que reciba N.
# Mientras el valor tenga mas de un digito, raiz_digital debera llamar a una
# subrutina recursiva sumdig, respetando las convenciones. raiz_digital devuelve
# el resultado a main, que es donde se realiza toda la entrada y salida. El
# programa repite la ejecucion a menos que N sea menor o igual a 0, con lo cual
# finaliza.
#
# Pseudocodigo (help):
# sumdig(n):
#     si n < 10: retornar n
#     retornar (n mod 10) + sumdig(n / 10)
#
# raiz_digital(n):
#     mientras n >= 10:
#         n = sumdig(n)
#     retornar n
#
# Criterios de evaluacion:
# Ademas de observar un minimo de conocimiento basico del manejo de registros y
# las operaciones elementales, se prestara atencion a la correcta programacion
# de funciones/subrutinas respetando las convenciones solicitadas, en particular
# el uso del stack en la recursion y en la llamada anidada. Se observara un
# manejo minimo de E/S (se sugiere abordarlo luego de completar las tareas
# principales) y que sabe documentar el codigo adecuadamente en ultimo plano.
#
# Ejemplo de ejecucion:
# Introduzca N: 9875
# La raiz digital es: 2
# Introduzca N: 1234
# La raiz digital es: 1
# Introduzca N: 999
# La raiz digital es: 9
# Introduzca N: 0
# Fin de programa

.data


.text
main:
	li $a0, 999		# $a0: N
	jal raiz_digital
	
	# salir
	li $v0, 10
	syscall 


# Subrutina: sumdig (no-hoja)
sumdig:
	# stack
	addi $sp, $sp, -16 	# $ra + $s0 (n) + $s1 (10) + $s2 (resto) = 4 x 4 = 16
	sw $ra, 12($sp)
	sw $s0, 8($sp)
	sw $s1, 4($sp)
	sw $s2, 0($sp)
	
	# resguardar argumento
	move $s0, $a0		# $s0: N
	
	# variable 10
	li $s1, 10
	
	# si n < 10: retornar n
	blt $s0, $s1, return_n	
	# retornar (n mod 10) + sumdig(n / 10)
	div $s0, $s1		# n / 10
	mfhi $s2		# $s2: resto
	mflo $a0		# $a0: cociente
	# llamar a sumdig
	jal sumdig
	# sumar para retornar
	move $t0, $v0
	add $v0, $s2, $t0	# resto + resultado 
	j fin_sumdig

return_n:
	move $v0, $s0		
	j fin_sumdig
	
fin_sumdig:
	lw $s2, 0($sp)
	lw $s1, 4($sp)
	lw $s0, 8($sp)
	lw $ra, 12($sp)
	addi $sp, $sp, 16 
	jr $ra
	
# Subrutina: raiz_digital (no-hoja)
raiz_digital:
	# stack
	addi $sp, $sp, -12		# N + $ra + var = 3 x 4 = 12
	sw $ra, 8($sp)
	sw $s0, 4($sp)
	sw $s1, 0($sp)
	
	# resguardar parámetro
	move $s0, $a0			# $s0: N
	
	# var = 10
	li $s1, 10
	
loop:	# si n < 10, termina
	blt $s0, $s1, fin_loop
	move $a0, $s0
	# n = sumdig(n)
	jal sumdig
	move $s0, $v0		
	j loop
	
fin_loop:
	move $v0, $s0
	
fin_raiz:
	lw $s1, 0($sp)	
	lw $s0, 4($sp)
	lw $ra, 8($sp)
	addi $sp, $sp, 12
	jr $ra