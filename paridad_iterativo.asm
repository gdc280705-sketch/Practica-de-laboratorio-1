.data	
	msj1: .asciiz "Ingrese un numero, para determinar su paridad"
	msj2: .asciiz "La paridad de su numero es: "
	
.text 

.globl main

main:

	
   	la $a0, msj1 #muestro el mensaje
   	li $v0, 4
   	syscall
   
   	li $v0, 5 #ahora pido un entero
   	syscall
  	 move $a0, $v0
   
   	jal paridad
  
  	move $t0, $v0
  
   	la $a0, msj2 #muestro el mensaje
   	li $v0, 4
   	syscall
   
   	li $v0, 1
	move $a0, $t0 #entero
	syscall
   
	li $v0, 10
	syscall

      
paridad:

	li $v0, 0 #contador
	for:
		
		beq $a0, $zero, fin_for
		
		andi $t1, $a0, 1 #agarro su ultimo bit a la derecha
		beq $t1, $zero, es_par
		#es impar:
		
			addi $v0, $v0, 1
			addi $a0, $a0, -1
			j for
		
		es_par:
			
			addi $v0, $v0, -1
			addi $a0, $a0, -1
			j for
			
	fin_for:
		jr $ra
