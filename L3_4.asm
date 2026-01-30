    INCLUDE Irvine32.inc

.data
  source BYTE "лёша на горе рога нашёл", 0
  result BYTE LENGTHOF source DUP(0)
  whitespace BYTE 20h
.code
    main PROC
  mov esi, OFFSET source
  mov ecx, LENGTHOF source
  mov ebx, TYPE source
  call DumpMem
  
  mov edi, OFFSET result
  mov esi, OFFSET source
  mov ecx, LENGTHOF source
  
  mov eax, ecx
  add eax, esi ;адрес последнего символа кроме нулевых в source
  sub eax, 2  ;пропуск нуль-терминанта
  
  mov ecx, 4
  
  L1:
    mov bl, [eax]
    mov [edi], bl
    inc edi
    dec eax
  loop L1
  
  mov bl, whitespace
  mov [edi], bl
  inc edi
  
  mov bl, [eax]
  mov [edi], bl
  
  dec eax
  inc edi
  dec eax
  
  mov bl, [eax]
  mov [edi], bl
  inc edi
  dec eax
  
  mov bl, whitespace
  mov [edi], bl
  inc edi
  
  mov ecx, 3
  L2:
    mov bl, [eax]
    mov [edi], bl
    inc edi
    dec eax
  loop L2
  dec eax
  
  mov bl, [eax]
  mov [edi], bl
  inc edi
  dec eax
  
  mov bl, whitespace
  mov [edi], bl
  inc edi
  
  mov ecx, 3
  L3:
    mov bl, [eax]
    mov [edi], bl
    inc edi
    dec eax
  loop L3
  dec eax
  
  mov bl, [eax]
  mov [edi], bl
  inc edi
  dec eax
  
  mov bl, whitespace
  mov [edi], bl
  inc edi
  
  mov bl, [eax]
  mov [edi], bl
  inc edi
  dec eax
  dec eax
  
  mov ecx, 4
  L4:
    mov bl, [eax]
    mov [edi], bl
    inc edi
    dec eax
  loop L4
  
  
  mov esi, OFFSET result
  mov ecx, LENGTHOF result
  mov ebx, TYPE result
  call DumpMem
    exit
    main ENDP
  
  
  
    END main