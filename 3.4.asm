.data
prompt: .asciz "Enter number (1-7): "
error:  .asciz "Invalid day number!\n"
days:   .asciz "Sontaha\0Mantaha\0Labobeli\0Laboraro\0Labone\0Labohlano\0Moqebelo"

.text
.globl _start
_start:
    # prompt
    la a0, prompt
    li a7, 4
    ecall

    # read number
    li a7, 5
    ecall
    mv t0, a0

    # check bounds
    li t1, 1
    blt t0, t1, print_error
    li t1, 7
    bgt t0, t1, print_error

    # loop through names until right one
    la t1, days
    li t2, 0
find_day:
    addi t2, t2, 1
    beq t2, t0, print_day
skip:
    lb t3, 0(t1)       # read char
    addi t1, t1, 1
    bnez t3, skip      # skip till null char
    j find_day

print_day:
    mv a0, t1
    li a7, 4
    ecall
    j exit

print_error:
    la a0, error
    li a7, 4
    ecall

exit:
    li a7, 10
    ecall
