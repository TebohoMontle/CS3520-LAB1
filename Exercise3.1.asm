.data
prompt:   .asciz "Enter grains in litres: "
result1:  .asciz "Makopokopo (20L): "
result2:  .asciz "\nRemaining litres: "

.text
.globl _start
_start:
    # ask for litres
    la a0, prompt
    li a7, 4
    ecall

    # read number
    li a7, 5
    ecall
    mv t0, a0       # litres in t0

    li t1, 20
    div t2, t0, t1  # t2 = how many full buckets
    rem t3, t0, t1  # t3 = leftover litres

    # print how many makopokopo
    la a0, result1
    li a7, 4
    ecall
    mv a0, t2
    li a7, 1
    ecall

    # print remainder
    la a0, result2
    li a7, 4
    ecall
    mv a0, t3
    li a7, 1
    ecall

    li a7, 10
    ecall
