.section .text
.global cal_hamming

cal_hamming:

    mov $0, %ecx    # Hamming Distance Count

bytes_2_bits:
    # Loads first byte of strings into register
    mov (%rdi), %al
    mov (%rsi), %bl

    # Tests for end of strings, jumping to ret_hamming if we reach the end of 
    # any of the string
    test %al, %al
    je ret_hamming
    test %bl, %bl
    je ret_hamming

    mov $8, %edx    # Splits byte into 8 bits

hamming_count:
    # gets bits from first and second byte
    shl $1, %al
    setc %r8b
    shl $1, %bl
    setc %r9b

    cmp %r8b, %r9b  # compares 
    je next_bit     # if equal, moves to next bit
    inc %ecx        # if not equal, add hamming distance

next_bit:
    #  move to next bit, repeating until byte is finished
    dec %edx
    jnz hamming_count

    # move to next character
    inc %rdi
    inc %rsi
    jmp bytes_2_bits

ret_hamming:
    # return counter to C file
    mov %ecx, %eax
    ret


.section .note.GNU-stack,"",@progbits
