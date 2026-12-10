# int suma(int n) {
#     if (n <= 0) return 0;
#     return n + suma(n - 1);
# }

.data

.text
main:
	# cargar argumento
	li $a0, 3
	
	# llamar a suma
	jal suma
	
	# mostrar resultado
	move $a0, $v0
	li $v0, 1
	syscall
	
	# salir
	li $v0, 10
	syscall
suma:	
	# stack
	addi $sp, $sp, -12
	sw $ra, 8($sp)
	sw $s0, 4($sp)
	sw $s1, 0($sp)
	
	move $s0, $a0	# $s0: n

	# (n > 0)
	bgtz $s0, retorno2
	move $v0, $zero
	j fin_suma

retorno2:
	# (n - 1)
	move $s1, $s0
	addi $s1, $s1, -1
	move $a0, $s1
	jal suma
	# return n + suma (n - 1)
	add $v0, $s0, $v0

fin_suma:
	lw $s1, 0($sp)
	lw $s0, 4($sp)
	lw $ra, 8($sp)
	addi $sp, $sp, 12
	jr $ra