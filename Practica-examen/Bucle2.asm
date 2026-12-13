# 2. Sumar los enteros de A a B inclusive: (3, 3) ? 3, (1, 10) ? 55.

.data

.text
main:   
	# cargar argumentos
	li $a0, 1
	li $a1, 10

	# llamar a la subrutina sumador
	jal sumador
	
	# salir
	li $v0, 10
	syscall

sumador:
	# va de A a B inclusive
	# $a0: i
	# acumulador
	li $t0, 0
bucle:
	# si i > B, termina
	bgt $a0, $a1, fin_bucle
	# sumo i al acumulador	
	add $t0, $t0, $a0
siguiente:
	# avanzo al siguiente nro
	addi $a0, $a0, 1
	j bucle		
fin_bucle:
	# retorna resultado
	move $v0, $t0
	jr $ra 		
					
						
								
		