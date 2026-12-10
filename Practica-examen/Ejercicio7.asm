# Arquitectura de las Computadoras I
# Minimo Comun Multiplo (MCM) mediante el Algoritmo de Euclides
#
# Introduccion:
# El Maximo Comun Divisor (MCD) entre dos numeros enteros positivos A y B puede
# obtenerse mediante el algoritmo de Euclides, que consiste en reemplazar
# sucesivamente el numero mayor por el resto de la division entera entre ambos
# hasta que el resto sea cero; el ultimo divisor utilizado es el MCD. A partir
# de este valor, el Minimo Comun Multiplo (MCM) se calcula como:
#   MCM(A, B) = (A * B) / MCD(A, B)
#
# Consigna:
# Hacer un programa en assembly de MIPS R2000 utilizando el simulador MARS,
# respetando las convenciones, que solicite dos numeros enteros estrictamente
# positivos A y B, calcule su Minimo Comun Multiplo y repita la ejecucion a
# menos que alguno de los dos valores ingresados sea menor o igual a 0, en cuyo
# caso debera finalizar el programa.
# Para ello debera implementar una subrutina 'mcm' que reciba A y B como
# argumentos, invoque a una subrutina 'mcd' para obtener el Maximo Comun
# Divisor y luego calcule y retorne el MCM al programa principal (main), que es
# donde se realiza toda la entrada y salida. Respete los mensajes del ejemplo.
#
# Ejemplo de ejecucion:
# Introduzca A: 12
# Introduzca B: 18
# El MCM es: 36
# Introduzca A: 7
# Introduzca B: 5
# El MCM es: 35
# Introduzca A: 0
# Fin de programa

.data
msje_A:		.asciiz "Introduzca A: "
msje_B: 	.asciiz "Introduzca B: "
msje_MCM:	.asciiz "El MCM es: "
msje_fin:	.asciiz "Fin de programa"
salto:		.asciiz "\n"

.text
main: 
	# li $a0, 7
	# li $a1, 5
	
	# solicitar A
	la $a0, msje_A
	li $v0, 4
	syscall
	
	# leer A
	li $v0, 5
	syscall
	move $t0, $v0
	
	# validar A
	beqz $t0, fin_main
	
	# solicitar B
	la $a0, msje_B
	li $v0, 4
	syscall
	      
	# leer B
	li $v0, 5
	syscall
	move $t1, $v0      
	     
	# validar B
	beqz $t1, fin_main   
	
	# cargar argumentos
	move $a0, $t0
	move $a1, $t1
	
	# llamar mcm                                            
	jal mcm
	
	# salvar resultado
	move $t2, $v0
	
	# imprimir msje_MCM
	la $a0, msje_MCM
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
	
fin_main:
	# imprimir msje_fin
	la $a0, msje_fin
	li $v0, 4
	syscall
			
	# salir		
	li $v0, 10
	syscall

# Minimo Comun Multiplo (no-hoja)
mcm:	
	# stack
	addi $sp, $sp, -16 	# A + B + $ra + variable = 4 x 4 = 16 
	sw $ra, 12($sp)
	sw $s0, 8($sp)
	sw $s1, 4($sp)
	sw $s2, 0($sp)
	
	move $s0, $a0		# $s0: A
	move $s1, $a1		# $s1: B
	
	# (A * B)
	mul $s2, $s0, $s1
	# llamar a mcd
	jal mcd
	# (A * B) / mcd (A, B)
	div $s2, $v0
	mflo $v0	

fin_mcm:
	lw $s2, 0($sp)
	lw $s1, 4($sp)
	lw $s0, 8($sp)	
	lw $ra, 12($sp)
	addi $sp, $sp, 16 
	jr $ra

# Maximo Comun Divisor (hoja)
mcd:
	# $a0: A
	# $a1: B
	beqz $a1, return1
	beqz $a0, return2
	bgt $a0, $a1, A_mayor	# A > B?
	# B es mayor
	div $a1, $a0		# B / A
	mfhi $a1		# $a1: resto
	j mcd
	
A_mayor:		
	# A es mayor
	div $a0, $a1		# A / B
	mfhi $a0		# $a0: resto
	j mcd

return1:
	move $v0, $a0
	jr $ra
	
return2:
	move $v0, $a1
	jr $ra	
