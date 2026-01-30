INCLUDE Irvine32.inc

.data
    counter DWORD ?      
    array BYTE 255 DUP(0)
    msg1 BYTE "Enter length: ", 0
    msg2 BYTE "Enter the numbers: ", 0
    msg3 BYTE "Answer: ", 0

.code
main PROC
    mov edx, OFFSET msg1
    call WriteString
    call ReadInt
    mov counter, eax
    mov ecx, eax

    mov esi, 0

    mov edx, OFFSET msg2
    call WriteString
    call Crlf
Loop_zapis:
    call ReadInt
    mov array[esi], al
    inc esi
    loop Loop_zapis

    mov ecx, counter
    mov esi, 0
    xor eax, eax
Loop_sum:
    movzx ebx, array[esi]      ; Загрузить байт с расширением до двойного слова
    add eax, ebx           
    inc esi
    loop Loop_sum

    xor edx, edx               
    mov ecx, counter       
    div ecx  
    
    mov edx, OFFSET msg3
    call WriteString
    call WriteInt
    exit

main ENDP
END main