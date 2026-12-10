# Arquitectura de las Computadoras I
# Coeficiente Binomial en forma recursiva
# 
# Introduccion:
# En combinatoria, el coeficiente binomial C(n, k) representa la cantidad de
# subconjuntos de k elementos que pueden elegirse de un conjunto de n elementos
# (con n >= 0 y 0 <= k <= n). Puede definirse de manera recursiva utilizando la
# identidad de Pascal:
#   C(n, k) = C(n - 1, k - 1) + C(n - 1, k)
# con los casos base C(n, 0) = 1 y C(n, n) = 1.
#
# Consigna:
# Hacer un programa en assembly de MIPS R2000, respetando las convenciones, que
# solicite dos enteros no negativos N y K en main y calcule C(N, K) mediante una
# subrutina recursiva llamada 'comb' que reciba N y K y devuelva el resultado.
# En main, si cualquiera de los dos numeros ingresados es negativo (< 0), el
# programa debe finalizar inmediatamente. Si ambos son no negativos pero K > N,
# debe informar "Error: K no puede ser mayor que N" y volver a solicitar los
# valores sin llamar a la subrutina. Respete los mensajes del ejemplo.
#
# Estrategia (pseudocodigo):
# int comb(int n, int k) {
#     if (k == 0 || k == n) {
#         return 1;
#     } else {
#         int c1 = comb(n - 1, k - 1);
#         int c2 = comb(n - 1, k);
#         return c1 + c2;
#     }
# }
#
# Ejemplo de ejecucion:
# Introduzca N: 5
# Introduzca K: 2
# El combinatorio es: 10
# Introduzca N: 6
# Introduzca K: 3
# El combinatorio es: 20
# Introduzca N: 3
# Introduzca K: 5
# Error: K no puede ser mayor que N
# Introduzca N: -1
# Fin de programa

.data
msje_N:		.asciiz "Introduzca N: "
msje_K:		.asciiz "Introduzca K: "
msje_C:		.asciiz "El combinatorio es: "
msje_error:	.asciiz "Error: K no puede ser mayor que N"
msje_fin:	.asciiz "Fin de programa"
salto:		.asciiz "\n"

.text
main:
	# solicitar N
	la $a0, msje_N
	li $v0, 4
	syscall
	
	# leer N
	li $v0, 5
	syscall
	move $t0, $v0
	
	# validar N < 0
	bltz $t0, fin_main
	
	# solicitar K
	la $a0, msje_K
	li $v0, 4
	syscall
	
	# leer K
	li $v0, 5
	syscall
	move $t1, $v0

	# validar K < 0
	bltz $t1, fin_main

	# validar K > N
	blt $t0, $t1, error	

	# cargar argumentos
	move $a0, $t0
	move $a1, $t1

	# llamar a comb
	jal comb
	
	# resguardar resultado
	move $t2, $v0
	
	# imprimir msje_C
	la $a0, msje_C
	li $v0, 4
	syscall
	
	# imprimir resultado
	move $a0, $t2
	li $v0, 1
	syscall
	
	# imprimir salto
	la $a0, salto
	li $v0, 4
	syscall
	
	# repetir
	j main	
	
error:
	la $a0, msje_error
	li $v0, 4
	syscall
	# imprimir salto
	la $a0, salto
	li $v0, 4
	syscall
	# volver a main
	j main	
	
fin_main:
	# imprimir msje_fin
	la $a0, msje_fin
	li $v0, 4
	syscall
		
	# salir			
	li $v0, 10
	syscall
	
# Subrutina: comb	
comb:
	# stack
	addi $sp, $sp, -16 	# $ra + N + K + variable = 4 x 4 = 16
	sw $ra, 12($sp)
	sw $s0, 8($sp)
	sw $s1, 4($sp)
	sw $s2, 0($sp)
	
	# preservar argumentos
	move $s0, $a0		# $s0: N
	move $s1, $a1		# $s1: K
	
	# (k == 0 || k == n)
	beqz $s1, return1
	beq $s0, $s1, return1
	# comb(n - 1, k - 1)
	addi $a0, $a0, -1	
	addi $a1, $a1, -1	
	jal comb
	move $s2, $v0
	# comb(n - 1, k)
	addi $s0, $s0, -1
	move $a0, $s0
	move $a1, $s1
	jal comb
	move $t0, $v0
	# return c1 + c2
	add $v0, $t0, $s2
	j fin_comb

return1:
	li $v0, 1
	j fin_comb
	
fin_comb:
	lw $s2, 0($sp)
	lw $s1, 4($sp)
	lw $s0, 8($sp)
	lw $ra, 12($sp)
	addi $sp, $sp, 16
	jr $ra
	
