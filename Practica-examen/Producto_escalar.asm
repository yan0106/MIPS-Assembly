# Introducción:
# El producto de escalar de un número por una matriz es una de las operaciones más conocidas.
# Dada una matriz A con componentes a(i,j) y un escalar ?, la matriz B = ?A se define
# cada componente como:
# b(i,j) = ?a(i,j) para todo i,j.
# Por ejemplo data la matriz:
# A =  2 3
#      7 1
# y un número escalar 3 entonces el producto escalar 3A es igual a:
# 3A = 6 9
#      21 3

# Consigna:
# Hacer un programa en assembly de MIPS R2000, respetando las convenciones, que solicite 
# un escalar y muestre el producto escalar. Para ello deberá realizar 3 funciones: 
# dotMat, dotVec y outMat. La función outMat es leaf y muestra la matriz. Se llama desde main.
# Tiene como argumento un puntero a matriz y el orden de la matriz.
# La funcion dotMat es una función no leaf que llama a dotVec. O sea que para calcular 
# el producto escalar de la matriz debe realizarse el producto escalar de los vectores fila.
# La función dotMat se llama desde main y debe recibir un punto a matriz, el orden, un escalar
# y un puntero a la matriz resultado.
# Finalmente está dotVec que calcula el producto escalar de los vectores fila. Se debe pasar
# un puntero a vector fila, el orden, el escalar y el puntero al vector resultante.
# El programa debe ser extensible a cualquier orden.

# Ejemplo de ejecución:
# Dada una matriz de enteros
# 2 3
# 7 1
# Entre un entero: 3
# El producto escalar resultante es:
# 6 9
# 21 3

.data
# matriz 2x2 (2 filas, 2 columnas)
fila1:		.word 2,3	# dirección base de la matriz
fila2:		.word 7,1 
orden:		.word 2
msje_matriz:	.asciiz "Dada una matriz de enteros\n"
msje_entero:	.asciiz "Entre un entero: "
msje_res:	.asciiz "El producto escalar resultante es: \n"
salto:		.asciiz "\n"
		.align 2
resultado:	.space 16	# 2 x 2 x 4 = 16 bytes para que entren los 4 enteros

.text
main:	
	# Imprimir msje_matriz
	la $a0, msje_matriz
	li $v0, 4
	syscall
	
	# Preparar argumentos para outMat
	la $a0, fila1		# $a0: dirección base de la matriz
	lw $a1, orden		# $a1: orden 2
	
	# Llamar a outMat
	jal outMat
	
	# Imprimir msje_entero
	la $a0, msje_entero
	li $v0, 4
	syscall
	
	# Leer entero ingresado
	li $v0, 5
	syscall
	move $t0, $v0
	
	# Preparar argumentos para dotMat
	la $a0, fila1		# $a0: puntero a matriz
	lw $a1, orden		# $a1: orden 2
	move $a2, $t0		# $a2: entero escalar
	la $a3, resultado	# $a3: puntero a la matriz resultado
	
	# Llamar a dotMat
	jal dotMat
	
	# Imprimir msje_res
	la $a0, msje_res
	li $v0, 4
	syscall
	
	# Preparar argumentos para outMat
	la $a0, resultado	# $a0: dirección de la matriz resultado
	lw $a1, orden		# $a1: orden 2
	
	# Llamar a outMat para imprimir matriz resultado
	jal outMat
	
	# Salir del programa
	li $v0, 10
	syscall
	
# Subrutina: outMat (hoja)
# Propósito: muestra por consola la matriz a evaluar
# Entrada: $a0: puntero a la matriz (dirección base); $a1: orden de la matriz
 	 	
outMat:	
	move $t0, $a0		# copia la dirección base de la matriz
	move $t1, $a1		# copia el nro de orden
	
loop_i: beqz $t1, fin_i		# si orden = 0, leyó todo, salta a fin_i
	move $t2, $a1 		# contador columnas = 2
	j loop_j
	
loop_j:	beqz $t2, fin_j		# si el contador de col = 0, salta a fin_j
	# Leer primer elem
	lw $a0, 0($t0)
	# Imprimirlo
	li $v0, 1
	syscall
	# Imprimir espacio ' '
	li $a0, 32
	li $v0, 11
	syscall
	# Avanza el puntero
	addi $t0, $t0, 4
	# Descuenta 1 del contador de columnas
	addi $t2, $t2, -1
	# Salta a loop_j
	j loop_j	

fin_j:	# Imprime un salto de linea
	la $a0, salto
	li $v0, 4
	syscall
	# Resta 1 al contador de filas
	addi $t1, $t1, -1
	# Salta a loop_i para volver a empezar
	j loop_i

fin_i:	# Regresa 
 	jr $ra
 
# Subrutina: dotVec (hoja)
# Propósito: calcula el producto escalar de los vectores fila
# Entrada: $a0: puntero al vector fila; $a1: orden; $a2: entero escalar; $a3: puntero
# al vector resultante
# Salida: ninguna. Guarda el resultado en el vector resultado.

dotVec:
	move $t0, $a0		# puntero
	move $t1, $a1		# orden
	move $t3, $a3		# puntero al vector resultado
	
loop:	# condición de corte
	beqz $t1, fin_loop
	# leer elemento
	lw $t4, 0($t0)
	# producto escalar
	mul $t5, $t4, $a2	# $t5: elemento * entero escalar
	# guardar resultado
	sw $t5, 0($t3)
	# avanzar puntero
	addi $t0, $t0, 4
	# avanzar puntero resultado
	addi $t3, $t3, 4
	# restar 1 al contador
	addi $t1, $t1, -1
	# repetir
	j loop

fin_loop:
	jr $ra
	
# Subrutina: dotMat (no-hoja)
# Propósito: calcula el producto escalar de la matriz
# Entrada: $a0: puntero a la matriz ; $a1: orden; $a2: entero escalar; $a3: puntero
# a la matriz resultante
# Salida: ninguna

dotMat:
	# Reservar memoria stack
	addi $sp, $sp, -24	# 6 * 4 = 24 bytes
	sw $ra,	0($sp)
	sw $s0, 4($sp)
	sw $s1, 8($sp)
	sw $s2, 12($sp)
	sw $s3, 16($sp)
	sw $s4, 20($sp)
	
	# mover a registros seguros
	move $s0, $a0		# puntero
	move $s1, $a1		# contador filas
	move $s2, $a2		# entero escalar
	move $s3, $a3		# puntero al vector resultado
	move $s4, $a1		# orden original
	
loop_dm:
	# Condición de corte
	beqz $s1, fin_loop_dm
	# Cargar argumentos para dotVec
	move $a0, $s0		# puntero
	move $a1, $s4		# orden original
	move $a2, $s2		# entero escalar
	move $a3, $s3		# puntero al vec resultado
	jal dotVec
	# Restar 1 al contador de filas
	addi $s1, $s1, -1
	# Avanzar el puntero de la matriz
	mul $t1, $s4, 4		# $t1 = orden * 4 bytes = 8
	add $s0, $s0, $t1	# $s0 avanza 8 bytes
	# Avanzar el puntero del resultado
	add $s3, $s3, $t1	# $s3 avanza 8 bytes
	j loop_dm
	
fin_loop_dm:	
	# Devolver memoria
	lw $s4, 20($sp)
	lw $s3, 16($sp)
	lw $s2, 12($sp)
	lw $s1, 8($sp)
	lw $s0, 4($sp)
	lw $ra,	0($sp)
	addi $sp, $sp, 24
	jr $ra
	
	