# Arquitectura de las Computadoras I 
# Producto interno escalado de vectores
# 
# Introduccion:
# Dados dos vectores de enteros U = (u1, u2, ..., un) y V = (v1, v2, ..., vn)
# de dimension N, y un numero escalar lambda, el producto interno escalado se
# define como:
#   R = lambda * (U . V) = lambda * sumatoria(ui * vi) desde i=1 hasta n
# Por ejemplo, para U = (2, 3, 1, 4), V = (5, 2, 6, 1) y lambda = 3, el producto
# interno es (2*5 + 3*2 + 1*6 + 4*1) = 26, y el resultado escalado es 3*26 = 78.
#
# Consigna:
# Hacer un programa en assembly de MIPS R2000, respetando las convenciones, que
# parta de dos vectores de enteros U y V y su dimension N definidos en .data.
# El programa debe solicitar un entero escalar lambda por consola, calcular el
# producto interno escalado y repetir la ejecucion hasta que se ingrese
# lambda = 0, momento en el cual debe finalizar.
# Para ello debera implementar 2 subrutinas:
# - dotVec (subrutina hoja): Recibe los punteros base a ambos vectores U y V y
#   la dimension N. Recorre ambos arreglos mediante aritmetica de punteros y
#   devuelve su producto interno (U . V).
# - scaledDot (subrutina no-hoja): Se llama desde main. Recibe los punteros a
#   U y V, la dimension N y el escalar lambda. Llama a dotVec, multiplica el
#   valor devuelto por lambda y retorna el resultado final a main.
# El programa debe ser extensible a cualquier dimension N modificando unicamente
# los datos en .data.
#
# Ejemplo de ejecucion:
# Introduzca el escalar: 3
# El resultado es: 78
# Introduzca el escalar: -2
# El resultado es: -52
# Introduzca el escalar: 0
# Fin de programa


.data
vector_U:	.word 2, 3, 1, 4
vector_V:	.word 5, 2, 6, 1
dim:		.word 4
escalar:	.asciiz "Introduzca el escalar: "
res:		.asciiz "El resultado es: "
fin:		.asciiz "Fin de programa"
salto:		.asciiz "\n"

.text
main:
	# solicitar el escalar
	la $a0, escalar
	li $v0, 4
	syscall
	
	# leer el entero ingresado
	li $v0, 5
	syscall
	move $t1, $v0
	
	# si es 0
	beqz $t1, fin_main
	
	# cargar parámetros
	la $a0, vector_U
	la $a1, vector_V
	lw $a2, dim		# dimensión n
	move $a3, $t1		# escalar lambda
	
	# llamar a scaledDot
	jal scaledDot

	# resguardar resultado
	move $t0, $v0

	# imprimir msje res
	la $a0, res
	li $v0, 4
	syscall
	
	# imprimir entero
	move $a0, $t0
	li $v0, 1
	syscall

	# imprimir salto de línea
	la $a0, salto
	li $v0, 4
	syscall

	# repetir
	j main

fin_main:
	# imprimir fin del programa
	la $a0, fin
	li $v0, 4
	syscall
	
	# salir 
	li $v0, 10
	syscall

# Subrutina: scaledDot (no-hoja)
scaledDot:
	# stack
	addi $sp, $sp, -20	# U + V + dim + lambda + $ra = 5 x 4 = 20
	sw $ra, 16($sp)
	sw $s0, 12($sp)
	sw $s1, 8($sp)
	sw $s2, 4($sp)
	sw $s3, 0($sp)
	
	# resguardar parámetros
	move $s0, $a0		# $s0: vector_U
	move $s1, $a1		# $s1: vector_V
	move $s2, $a2		# $s2: dim
	move $s3, $a3		# $s3: lambda
	
	# llamar a dotVec
	jal dotVec
	
	# multiplicar el valor devuelto x lambda
	move $t0, $v0
	mul $t0, $t0, $s3
			
fin_sd:
	move $v0, $t0
	lw $s3, 0($sp)	
	lw $s2, 4($sp)
	lw $s1, 8($sp)
	lw $s0, 12($sp)
	lw $ra, 16($sp)
	addi $sp, $sp, 20
	jr $ra

# Subrutina: dotVec (hoja)
dotVec:
	li $t3, 0		# inicializo sumador
bucle:	beqz $a2, fin_bucle	# n == 0, fin_bucle
	lw $t0, 0($a0)		# leo el contenido
	lw $t1, 0($a1)		# leo el contenido
	mul $t2, $t0, $t1	# (ui.vi)	
	add $t3, $t3, $t2	# sumatoria
	addi $a0, $a0, 4	# avanzo el puntero del vector U
	addi $a1, $a1, 4	# avanzo el puntero del vector V
	addi $a2, $a2, -1	# resta 1 a n		
	j bucle
	
fin_bucle:
	move $v0, $t3
	jr $ra