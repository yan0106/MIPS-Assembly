
.data


.text
main:	
	li $a0, 2	# numero: a
	li $a1, 5	# potencia: b
	jal pow
	
	# salir
	li $v0, 10
	syscall

# Subrutina: pow
pow:	
	# stack
	addi $sp, $sp, -12
	sw $ra, 8($sp)
	sw $s0, 4($sp)
	sw $s1, 0($sp)
	
	# mover los parámetros
	move $s0, $a0
	move $s1, $a1

	# if (b > 1)
	ble $s1, 1, caso_base
	# if (b && 1)
	andi $t0, $s1, 1	# 0 = par ; 1 = impar
	beqz $t0, caso_par
	# return pow (a, b-1) * a
	addi $s1, $s1, -1
	move $a0, $s0
	move $a1, $s1
	jal pow
	# *a
	mul $v0, $v0, $s0
	j fin_pow
		
caso_par:
	# int c = pow(a, b>>1)
	srl $s1, $s1, 1
	move $a0, $s0
	move $a1, $s1
	jal pow
	# return c * c
	mul $v0, $v0, $v0
	j fin_pow	
	
caso_base:	
	# return a;
	move $v0, $s0
	
fin_pow:
	lw $s1, 0($sp)
	lw $s0, 4($sp)
	lw $ra, 8($sp)
	addi $sp, $sp, 12
	jr $ra
	