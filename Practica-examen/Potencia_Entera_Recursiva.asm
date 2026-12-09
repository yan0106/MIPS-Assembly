# Arquitectura de las Computadoras I
# Examen final en máquina 01/12/26
# Potencia entera en forma recursiva
#
# Introducción:
# La potencia entera es muy simple de calcular mediante el producto. Pero existe una forma recursiva que
# utiliza las propiedades de la división entera que es muy elegante. La idea es que si quiero elevar x a un
# numero par, por ejemplo 10, entonces como 10 es par es divisible por 2 y puedo expresar x^10 = x^5.x^5 con lo
# cual tengo que concentrarme en obtener x^5 y luego multiplicarlo por si mismo. Ahora para calular x^5 sería
# buena idea expresarlo en términos de un caso anterior par como 5 es impar basta con expresar x^5 = x^4 x y
# ahora calcular x^4 con el método explicado.
#
# Consigna:
# Hacer un programa en assembly de MIPS R2000 utilizando el simulador SPIM, respetando las convenciones,
# que solicite dos números e informe cuál es la potencia, utilizando el algoritmo presentado y repita la acción a
# menos que uno de los números sea 0 con lo cuál abandonará el programa. Para ello realizará una subrutina
# pow que toma como argumentos dos enteros y devuelve la potencia llamada desde main que es donde se hace
# toda la entrada y salida. Respete los mensajes en el ejemplo de ejecución.
#
# Estrategia:
# A continuación se provee un pseudocódigo del algoritmo de la subrutina pow a implementar para facilitar su
# codificación:
# int pow(int a, int b){
#   if (b>1) {
#     if (b&&1) return pow(a,b-1)*a; // b&&1 is true if b is odd
#     else {
#       int c = pow(a,b>>1);
#       return c*c;
#     }
#   } else return a;
# }
#
# Ejemplo de ejecución:
# Introduzca un numero: 2
# Introduzca otro número: 5
# 2^5 es: 32
# Introduzca un numero: 5
# Introduzca otro número: 5
# 5^5 es: 5120
# Introduzca un numero: 0
# Fin programa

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
	
