# 5. Invertir los dígitos de un número: 1200 -> 21.

.data

.text
main:
	# cargar argumento
	li $a0, 1200
	
	# llamar a invertir
	jal invertir
	
	# salir
	li $v0, 10
	syscall

# Subrutina: invertir (hoja)
# Propósito: dado un número, lo procesa e invierte sus dígitos
# Entrada: $a0: n
# Salida: $v0: n invertido

# n mod 10 da el último dígito (1234 -> 4).
# n / 10 descarta ese último dígito (1234 -> 123)

# rev = 0
# mientras n != 0:
#    digito = n mod 10
#    rev = rev * 10 + digito
#    n = n / 10
# retornar rev

invertir:
	li $t0, 0	# rev
	li $t1, 10	# $t1: 10, para dividir y multiplicar
bucle:
	beqz $a0, fin_bucle
	div $a0, $t1	# n / 10
	mfhi $t2	# $t2: digito (resto)
	mul $t0, $t0, $t1
	add $t0, $t0, $t2
	div $a0, $a0, $t1
	j bucle
			
fin_bucle:
	# retornar rev
	move $v0, $t0
	jr $ra																				