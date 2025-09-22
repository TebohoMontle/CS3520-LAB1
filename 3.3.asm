

.data
prompt: .asciz "Enter height: "
star:   .asciz "*"
nl:     .asciz "\n"

.text
.globl _start
_start:
    # ask height
    la a0, prompt
    li a7, 4
    ecall

    # read height
    li a7, 5
    ecall
    mv t0, a0    # n

    li t1, 1     # line counter
outer_loop:
    bgt t1, t0, exit

    li t2, 1     # star counter
inner_loop:
    bgt t2, t1, newline
    la a0, star
    li a7, 4
    ecall
    addi t2, t2, 1
    j inner_loop

newline:
    la a0, nl
    li a7, 4
    ecall

    addi t1, t1, 1
    j outer_loop

exit:
    li a7, 10
    ecall
