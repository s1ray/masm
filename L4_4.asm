	INCLUDE Irvine32.inc

.data
    greeting       BYTE "Enter the number of elements (N): ", 0
    array         DWORD  100 DUP(?)       ; Массив для хранения последовательности
    firstNumber   DWORD 0
    secondNumber  DWORD 1

.code
main PROC
	call ClrScr
    mov edx, OFFSET greeting
    call WriteString
    call ReadInt                   
    mov edx, OFFSET array         
    mov ecx, eax      
    call GenerateSequence
    mov edx, OFFSET array                ; EDX = указатель на массив
    mov ecx, eax                         ; ECX = N 
    call PrintSequence
    exit
main ENDP

GenerateSequence PROC
    pushad                               ; Сохраняем все регистры
    mov esi, edx                         ; ESI = указатель на массив
    cmp ecx, 0
    jz done                              ; Если N = 0, пропускаем
    mov ebx, firstNumber
    mov [esi], ebx
    dec ecx
    jz done
    add esi, 4
    mov ebx, secondNumber
    mov [esi], ebx
    dec ecx
    jz done
    add esi, 4
    generate_loop:
        mov ebx, [esi-8]                ; Получаем элемент [i-2]
        mov edi, [esi-4]                ; Получаем элемент [i-1]
        imul ebx, 2
        add ebx, edi
        mov [esi], ebx                   ; Сохраняем новый элемент
        add esi, 4
    loop generate_loop
    done:
    popad                                ; Восстанавливаем регистры
    ret
GenerateSequence ENDP

PrintSequence PROC
    pushad
    mov esi, edx                         ; ESI = указатель на массив
    cmp ecx, 0
    jz print_done
    print_loop:
        mov eax, [esi]
        call WriteDec                    ; Выводим число
        mov al, ' '                  
        call WriteChar
        add esi, 4
    loop print_loop
    print_done:
        call Crlf
        popad
        ret
PrintSequence ENDP

END main