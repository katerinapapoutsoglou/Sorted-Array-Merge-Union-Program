.data
.align 2
in1:    .word 0, 1, 3, 4, 12
size1:	.word 5
in2:    .word 2, 4, 5, 8, 13
size2:	.word 5
out:    .space 40 #10x4

name1: .asciiz "\n"
name2: .asciiz "The out array is:"

.text
.globl main
main:
	la $a0, in1    #load address of in1
    	lw $a1, size1  #a1=arithmos stoixeion tou in1
    	
    	la $a2, in2    #load addess of in2
    	lw $a3, size2  #a3=arithmos stoixeion tou in2
    	
    	addi $sp,$sp,-4
    	
    	la $t9,out     #load adress of out    
    	sw $t9,($sp)
    	lw $t5,0($sp)
    	
    	la $s0, 0($a0) #s0 exei thn timh tou a0
    	move $s1,$a1 #s1 exei thn timh tou a1
    	la $s2, 0($a2) #s2 exei thn timh tou a2
    	move $s3,$a3 #s3 exei thn timh toy a3
    	
	jal merge      #klhsh merge 
	
	addi $sp,$sp,4 
	
	print:
    	li $v0, 4
    	la $a0, name2
    	
    	syscall
    
    	li $t6, 1
    	add $t3,$s1,$s3
    	
    	j print_loop
    
    	print_loop:
    	
	bgt $t6, $t3, end
	
	lw $t4, ($t5)
	
	li $v0,1
	move $a0,$t4
	syscall
	
	addi $t5,$t5,4
	addi $t6, $t6, 1
	j print_loop
	
	
	end:
    	li $v0, 10
    	syscall

merge:
    	li $t0,1
    	li $t1,1
    	li $t3,1
   
    	lw $t3, 0($sp)
    	
    for1:	#for ,in1
    	blt $t0, $s1, for2 
    	j print
    	
    	for2:	#for ,in2
    		bgt $t1, $s3, for1
    		
    		lw $s0, 0($a0)
    		lw $s2, 0($a2)
    		
    		#beqz $a1, MakingTwo
			
		beq $s0, $s2, Equal	
    		blt $s0, $s2, MakingOne  
    				
    		j MakingTwo	
    	
    	MakingOne :
    		sw $s0, 0($t9) #strore word in adress
    		
    		addi $a0, $a0, 4
    		
    		addi $t1,$t1, 1 #counter ++
    		
    		addi $t9,$t9,4
    	
    		j for2
    		
    	MakingTwo:
    		sw $s2, 0($t9)
    		
    		addi $a2, $a2, 4 
    		
    		addi $t0, $t0, 1 
    		
    		addi $t9,$t9,4
    		
    		j for1
    	Equal :
    		
    		sw $s0, 0($t9)
    		
    		addi $a0, $a0, 4
    	
    		addi $t1,$t1, 1 
    		
    		add $t9,$t9,4
    		
    		sw $s2, 0($t9)
    		
    		addi $a2, $a2, 4 
    	
    		addi $t0, $t0, 1 
    	
    		add $t9,$t9,4
    		
    		j for2
