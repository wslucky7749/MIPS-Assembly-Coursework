.data

systemTitle: .asciiz "\nSTUDENT RESULT MANAGEMENT SYSTEM\n\n"
idPrompt: .asciiz "Enter Student ID: "
id: .space 20
subject1prompt: .asciiz "Enter Subject 1 Mark: "
subject2prompt: .asciiz "Enter Subject 2 Mark: "
subject3prompt: .asciiz "Enter Subject 3 Mark: "
resultTitle: .asciiz "\n--------------------------------\nSTUDENT RESULT\n--------------------------------\n"
idMsg: .asciiz "Student ID    : "
subject1Msg: .asciiz "Subject 1     : "
subject2Msg: .asciiz "\nSubject 2     : "
subject3Msg: .asciiz "\nSubject 3     : "
averageMsg: .asciiz "\nAverage Mark  : "
gradeMsg: .asciiz "\nGrade         : "
gradeA: .asciiz "A\n"
gradeB: .asciiz "B\n"
gradeC: .asciiz "C\n"
gradeF: .asciiz "F\n"

.text
.globl main
main:

	li $v0, 4
	la $a0, systemTitle
	syscall

	li $v0, 4
	la $a0, idPrompt
	syscall

	li $v0, 8
	la $a0, id
	li $a1, 20
	syscall

	li $v0, 4
	la $a0, subject1prompt
	syscall

	li $v0, 5
	syscall
	move $t1, $v0

	li $v0, 4
	la $a0, subject2prompt
	syscall

	li $v0, 5
	syscall
	move $t2, $v0

	li $v0, 4
	la $a0, subject3prompt
	syscall

	li $v0, 5
	syscall
	move $t3, $v0

	move $a0, $t1
	move $a1, $t2
	move $a2, $t3
	jal calculateAverage
	move $t4, $v0

	move $a0, $t4
	jal determineGrade
	move $t7, $v0

	li $v0, 4
	la $a0, resultTitle
	syscall

	li $v0, 4
	la $a0, idMsg
	syscall

	li $v0, 4
	la $a0, id
	syscall

	li $v0, 4
	la $a0, subject1Msg
	syscall

	li $v0, 1
	move $a0, $t1
	syscall

	li $v0, 4
	la $a0, subject2Msg
	syscall

	li $v0, 1
	move $a0, $t2
	syscall

	li $v0, 4
	la $a0, subject3Msg
	syscall

	li $v0, 1
	move $a0, $t3
	syscall

	li $v0, 4
	la $a0, averageMsg
	syscall

	li $v0, 1
	move $a0, $t4
	syscall

	li $v0, 4
	la $a0, gradeMsg
	syscall

	li $v0, 4
	move $a0, $t7
	syscall

	li $v0, 10
	syscall

.end main

.globl calculateAverage
calculateAverage:

	add $t5, $a0, $a1
	add $t5, $t5, $a2

	li $t6, 3
	div $t5, $t6
	mflo $v0

	jr $ra

.end calculateAverage

.globl determineGrade
determineGrade:

	li $t8, 80
	bge $a0, $t8, returnA

	li $t8, 65
	bge $a0, $t8, returnB

	li $t8, 50
	bge $a0, $t8, returnC

	la $v0, gradeF
	jr $ra

returnA:
	la $v0, gradeA
	jr $ra

returnB:
	la $v0, gradeB
	jr $ra

returnC:
	la $v0, gradeC
	jr $ra

.end determineGrade