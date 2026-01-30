include Irvine32.inc

.data
    msgEnterCount   BYTE "Enter number of elements (1-20): ", 0
    msgEnterElement BYTE "Enter element ", 0
    msgColon        BYTE ": ", 0
    msgSorted       BYTE "Sorted array:", 0
    msgSpace        BYTE " ", 0
    msgError        BYTE "Invalid input! Please enter 1-20.", 0
    
    array           DWORD 20 DUP(?)
    count           DWORD ?

.code
main PROC
input_count:
    mov edx, OFFSET msgEnterCount
    call WriteString
    call ReadInt
    
    cmp eax, 1
    jl invalid_input
    cmp eax, 20
    jg invalid_input
    mov count, eax
    jmp input_elements

invalid_input:
    mov edx, OFFSET msgError
    call WriteString
    call Crlf
    jmp input_count

input_elements:
    mov ecx, count
    mov esi, 0
    mov ebx, 1

input_loop:
    mov edx, OFFSET msgEnterElement
    call WriteString
    mov eax, ebx
    call WriteDec
    mov edx, OFFSET msgColon
    call WriteString
    
    call ReadInt
    mov array[esi*4], eax
    
    inc esi
    inc ebx
    loop input_loop

    mov ecx, 1
outer_loop:
    cmp ecx, count
    jge sort_done
    
    mov eax, array[ecx*4]
    mov edx, ecx
    dec edx

inner_loop:
    cmp edx, 0
    jl end_inner
    cmp array[edx*4], eax
    jle end_inner
    
    mov ebx, array[edx*4]
    mov array[edx*4 + 4], ebx
    
    dec edx
    jmp inner_loop

end_inner:
    mov array[edx*4 + 4], eax
    
    inc ecx
    jmp outer_loop

sort_done:
    call Crlf
    mov edx, OFFSET msgSorted
    call WriteString
    call Crlf
    
    mov ecx, count
    mov esi, 0
print_loop:
    mov eax, array[esi*4]
    call WriteInt
    mov edx, OFFSET msgSpace
    call WriteString
    
    inc esi
    loop print_loop
    
    call Crlf
    exit
main ENDP

END main