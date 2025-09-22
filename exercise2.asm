.data
prompt: .asciz "Enter a positive integer: "
error:  .asciz "Error: Please enter a non-negative integer.\n"
result: .asciz "The factorial is: "

.text
.globl _start
_start:
    # print the prompt
    la a0, prompt
    li a7, 4
    ecall

    # read integer from user
    li a7, 5
    ecall
    mv t0, a0        # store input in t0 (this is n)

    # if n < 0, throw an error and quit
    blt t0, x0, print_error

    # setup: factorial=1, counter i=1
    li t1, 1
    li t2, 1

loop:
    bgt t2, t0, done   # stop when i > n
    mul t1, t1, t2     # factorial *= i
    addi t2, t2, 1     # i++
    j loop             # go again

done:
    # print label text
    la a0, result
    li a7, 4
    ecall

    # print the actual factorial result
    mv a0, t1
    li a7, 1           # syscall: print integer
    ecall
    j exit

print_error:
    la a0, error
    li a7, 4
    ecall

exit:
    li a7, 10          # syscall: exit
    ecall
