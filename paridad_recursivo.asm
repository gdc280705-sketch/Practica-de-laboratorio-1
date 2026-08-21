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

	beq $a0, $zero, caso_base
	
	add $sp, $sp, -8 #guardo valores en la pila
	sw $ra, 0($sp)
	sw $a0, 4($sp)
	

	addi $a0, $a0, -1 # n - 1
	jal paridad
	
	li $t0, 1 #el uno de la llamda actual
	sub $v0,$t0, $v0

	lw $ra, 0($sp) #saco los valores para regresarme a la llamada anterior
	lw $a0, 4($sp)
	add $sp, $sp, 8
	jr $ra
	
caso_base:
	li $v0,0
	jr $ra
	
