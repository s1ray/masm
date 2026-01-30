INCLUDE Irvine32.inc

.data
    input BYTE "Enter the current base  (2, 8, 10, 16): ", 0
    outputstr BYTE "Choose the base (2, 8, 10, 16): ", 0
    input_ch BYTE "Enter the number: ", 0
    result_ch BYTE "Resalt: ", 0
    continue_ch BYTE "Wanna continue'? (1 - yes, 0 - no): ", 0
    WRONG BYTE "Error!", 0
    input_buffer BYTE 33 DUP(0)
    outputstr_buffer BYTE 33 DUP(0)
    input_base DWORD ?
    outputstr_base DWORD ?
    number DWORD ?
    continue_choice DWORD ?

.code
main PROC
main_loop:
    mov edx, OFFSET input
    call WriteString
    call ReadInt
    mov input_base, eax

    mov edx, OFFSET input_ch
    call WriteString
    mov edx, OFFSET input_buffer
    mov ecx, SIZEOF input_buffer - 1
    call ReadString

    mov esi, OFFSET input_buffer
    call ConvertToDecimal

    mov edx, OFFSET outputstr
    call WriteString
    call ReadInt
    mov outputstr_base, eax

    mov esi, OFFSET outputstr_buffer
    call ConvertFromDecimal

    mov edx, OFFSET result_ch
    call WriteString
    mov edx, OFFSET outputstr_buffer
    call WriteString
    call Crlf

    mov edx, OFFSET continue_ch
    call WriteString
    call ReadInt
    mov continue_choice, eax
    cmp continue_choice, 1
    je main_loop

    exit
main ENDP

ConvertToDecimal PROC
    xor eax, eax
    xor ecx, ecx
    mov edx, 0
    L1:
        mov cl, BYTE PTR [esi]
        cmp cl, 'F'
        jg invalidd
        cmp cl, 0
        je L2
        sub cl, '0'

        cmp input_base, 2
        je binary_to_decimal
        cmp input_base, 8
        je octal_to_decimal
        cmp input_base, 10
        je decimal_to_decimal
        cmp input_base, 16
        je hex_to_decimal

    binary_to_decimal:
        cmp cl, 1
        jg invalidd
        movzx ecx, cl
        imul eax, 2
        add eax, ecx
        inc esi
        jmp L1

    octal_to_decimal:
        cmp cl, 8
        jg invalidd
        movzx ecx, cl
        imul eax, 8
        add eax, ecx
        inc esi
        jmp L1

    decimal_to_decimal:
        movzx ecx, cl
        imul eax, 10
        add eax, ecx
        inc esi
        jmp L1

    hex_to_decimal:
        cmp cl, 10
        jl valid_hex_input
        sub cl, 7
        cmp cl, 15
        jg check_lowercase
        jmp valid_hex_input

    check_lowercase:
        sub cl, 32
        jmp valid_hex_input

    valid_hex_input:
        movzx ecx, cl
        imul eax, 16
        add eax, ecx
        inc esi
        jmp L1
    invalidd:
        mov edx,  offset WRONG
        call WriteString
        call Crlf
        

    L2:
    mov number, eax
    ret
ConvertToDecimal ENDP

ConvertFromDecimal PROC
    mov eax, number
    mov ecx, 0
    mov ebx, outputstr_base
    L3:
        xor edx, edx
        div ebx
        cmp dl, 9
        jle print_digit
        add dl, 7
    print_digit:
        add dl, '0'
        push edx
        inc ecx
        cmp eax, 0
        jne L3
    L4:
        pop edx
        mov [esi], dl
        inc esi
        loop L4
    mov BYTE PTR [esi], 0
    ret
ConvertFromDecimal ENDP

END main