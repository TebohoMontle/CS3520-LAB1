
.data
prompt: .asciz "Enter number of cattle: "
msg1:   .asciz "Not enough for bohali\n"
msg2:   .asciz "Small herd\n"
msg3:   .asciz "Wealthy cattle owner\n"

.text
.globl _start
_start:
    # prompt
    la a0, prompt
    li a7, 4
    ecall

    # read number of cattle
    li a7, 5
    ecall
    mv t0, a0

    li t1, 8
    blt t0, t1, not_enough

    li t1, 20
    blt t0, t1, small_herd

    # wealthy case
    la a0, msg3
    li a7, 4
    ecall
    j exit

not_enough:
    la a0, msg1
    li a7, 4
    ecall
    j exit

small_herd:
    la a0, msg2
    li a7, 4
    ecall

exit:
    li a7, 10
    ecall
