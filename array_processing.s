.data

array: .space 40
title: .asciiz "Please Enter 10 Positive or Negative Integers.\n"
prompt: .asciiz "Integer "
colon: .asciiz " : "
positiveMsg: .asciiz "\nPositive Numbers: "
sumMsg: .asciiz "\nSum of All Positive Numbers: "
largestMsg: .asciiz "\nLargest Number: "
smallestMsg: .asciiz "\nSmallest Number: "
noneMsg: .asciiz "[None]"
comma: .asciiz ", "
newline: .asciiz "\n"

.text
.globl main
main:

	la $t0, array
	li $t1, 0
	li $t8, 1

	li $v0, 4
	la $a0, title
	syscall

inputLoop:

	beq $t1, 10, inputExit

	li $v0, 4
	la $a0, prompt
	syscall

	li $v0, 1
	move $a0, $t8
	syscall

	li $v0, 4
	la $a0, colon
	syscall

	li $v0, 5
	syscall

	sll $t2, $t1, 2
	add $t2, $t0, $t2
	sw $v0, 0($t2)

	addi $t1, $t1, 1
	addi $t8, $t8, 1

	j inputLoop

inputExit:

	li $t3, 0
	li $t7, 0
	li $t1, 0

	li $v0, 4
	la $a0, positiveMsg
	syscall

positiveLoop:

	beq $t1, 10, positiveExit

	sll $t2, $t1, 2
	add $t2, $t0, $t2
	lw $t4, 0($t2)

	blez $t4, positiveSkip

	add $t3, $t3, $t4

	beq $t7, 0, printPositive

	li $v0, 4
	la $a0, comma
	syscall

printPositive:

	li $v0, 1
	move $a0, $t4
	syscall

	addi $t7, $t7, 1

positiveSkip:

	addi $t1, $t1, 1
	j positiveLoop

positiveExit: 

	bgtz $t7, displaySum

	li $v0, 4
	la $a0, noneMsg
	syscall

displaySum:
	
	li $v0, 4
	la $a0, sumMsg
	syscall

	li $v0, 1
	move $a0, $t3
	syscall

	lw $t5, 0($t0)
	lw $t6, 0($t0)
	li $t1, 0

compareLoop:
	
	beq $t1, 10, compareExit

	sll $t2, $t1, 2
	add $t2, $t0, $t2
	lw $t4, 0($t2)

	bgt $t4, $t5, larger
	blt $t4, $t6, smaller

	addi $t1, $t1, 1
	j compareLoop

larger:
	
	move $t5, $t4
	addi $t1, $t1, 1
	j compareLoop

smaller:

	move $t6, $t4
	addi $t1, $t1, 1
	j compareLoop

compareExit:
	
	li $v0, 4
	la $a0, largestMsg
	syscall

	li $v0, 1
	move $a0, $t5
	syscall

	li $v0, 4
	la $a0, smallestMsg
	syscall

	li $v0, 1
	move $a0, $t6
	syscall

	li $v0, 4
	la $a0, newline
	syscall

	li $v0, 4
	la $a0, newline
	syscall

	li $v0, 10
	syscall

.end main