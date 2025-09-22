.data
msg: .asciz "Hello World\n"   # the message I want to see on screen

.text
.globl _start
_start:
    la a0, msg        # load the address of the string into a0 (arg0)
    li a7, 4          # 4 = print string syscall
    ecall             # actually do the system call

    li a7, 10         # 10 = exit program
    ecall             # and we’re done
