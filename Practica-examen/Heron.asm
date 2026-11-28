# Introducción:
# El matemático griego Herón de Alejandría encontró que dado los tres lados de un
# triángulo A, B y C, el cuadrado de su área corresponde a la siguiente expresión:
# S * (S - A) * (S - B) * (S - C)
# donde S es el semi perímetro que se calcula como la suma de sus lados y luego
# dividido por dos.

# Consigna: Hacer un programa en assembly de MIPS R2000 que solicite los tres lados A, B, C
# de un triángulo, enteros estrictamente positivos y calcule el cuadrado del área mediante
# una subrutina areasq que reciba los parámetros A, B, C y les pase dichos parámetros a
# una subrutina llamada semip para que calcule el semiperímetro, respetando las convenciones.
# Cuando semip devuelva S, utiliza la fórmula de Herón para obtener el cuadrado del área y 
# retórnala al programa principal respetando las convenciones para imprimirlo y repetir la 
# ejecución al menos que alguno de los tres lados sea 0 (si un lado es 0 no tiene sentido 
# calcular el área), con lo cual el programa debe finalizar.

# Ejemplo de ejecución:
# Introduzca A: 10
# Introduzca B: 12
# Introduzca C: 20
# El area cuadrada es: 2079
# Introduzca A: 5
# Introduzca B: 4
# Introduzca C: 7
# El area cuadrada es: 96
# Introduzca A: 0
# Fin de programa

.data
msje1:		.asciiz "Introduzca A: "
msje2:		.asciiz "Introduzca B: "
msje3:		.asciiz "Introduzca C: "
msje_res:	.asciiz "El area cuadrada es: "
msje_fin: 	.asciiz	"Fin de programa"

.text
main:	
	# Solicitar A
	la $a0, msje1
	li $v0, 4
	syscall
	
	# Leer entero ingresado
	li $v0, 5
	syscall
	move $t0, $v0
	
	# Validar rango
	blez $t0, fin_main
	
	# Solicitar B
	la $a0, msje2
	li $v0, 4
	syscall
	
	# Leer entero ingresado
	li $v0, 5
	syscall
	move $t1, $v0
	
	# Validar rango
	blez $t1, fin_main

	# Solicitar C
	la $a0, msje3
	li $v0, 4
	syscall
	
	# Leer entero ingresado
	li $v0, 5
	syscall
	move $t2, $v0
	
	# Validar rango
	blez $t2, fin_main	

	# Preparar argumentos
	move $a0, $t0		# A
	move $a1, $t1		# B
	move $a2, $t2		# C
	
	# Llamar a areasp
	jal areasq
	
	# Capturar el resultado
	move $t0, $v0
	
	# Imprimir msje resultado
	la $a0, msje_res
	li $v0, 4
	syscall

	# Imprimir entero
	move $a0, $t0
	li $v0, 1
	syscall

	# Imprimir salto de linea
	li $a0, 10
	li $v0, 11
	syscall

	# Repetir
	j main	

fin_main:	
	# Imprimir msje_fin
	la $a0, msje_fin
	li $v0, 4
	syscall
	
	# Salir
	li $v0, 10
	syscall
	
# Subrutina: areasq (no-hoja)
# Propósito: calcular el cuadrado del área de un triángulo y lo retorna
# Entrada: $a0: lado A ; $a1: lado B ; $a2: lado C
# Salida: $v0: resultado de la operación

areasq:
	# Reservar memoria en la pila
	addi $sp, $sp, -16	# $ra + A + B + C = 4 * 4 = 16
	sw $ra, 12($sp)		
	sw $s0, 8($sp)		# A
	sw $s1, 4($sp)		# B
	sw $s2, 0($sp)		# C
	
	# Resguardar lados
	move $s0, $a0
	move $s1, $a1
	move $s2, $a2
	
	# preparar parámetros
	move $a0, $s0
	move $a1, $s1
	move $a2, $s2
	jal semip
	move $t0, $v0		# S
	# (S - A)
	sub $t1, $t0, $s0
	# (S - B)
	sub $t2, $t0, $s1
	# (S - C)
	sub $t3, $t0, $s2
	# S * (S - A)
	mul $t4, $t0, $t1
	# resultado * (S -B)
	mul $t4, $t4, $t2
	# resultado * (S - C)
	mul $t4, $t4, $t3
	# Retornar
	move $v0, $t4
	
fin_areasp:	
	# Devolver memoria
	lw $s2, 0($sp)	
	lw $s1, 4($sp)
	lw $s0, 8($sp)
	lw $ra, 12($sp)
	addi $sp, $sp, 16
	jr $ra
	
# Subrutina: semip
# Propósito: calcula el semiperímetro del triángulo
# Entrada: $a0: A ; $a1: B ; $a2: C
# Salida: $v0: resultado

semip:
	# Sumar los lados
	add $t0, $a0, $a1	# $t0 = A + B
	add $t0, $t0, $a2	# $t0 = $t0 + C
	# Dividir por 2
	li $t2, 2
	div $t1, $t0, $t2	# $t1 = (A + B + C) / 2
	# Retornar 
	move $v0, $t1
	jr $ra
	