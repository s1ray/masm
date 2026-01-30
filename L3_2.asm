    INCLUDE Irvine32.inc

.data
  first DWORD 0d
  second = 0d
  third = 1d
.code
    main PROC
    mov eax, first
    call DumpRegs
    mov eax, second
    call DumpRegs
    mov eax, third
    call DumpRegs
    mov esi, first
    mov ebx, second
    mov edx, third
    mov ecx, 17
    L1:
      mov eax, esi
      add eax, ebx
      add eax, edx
      call DumpRegs
      mov esi, ebx
      mov ebx, edx
      mov edx, eax
    loop L1
    exit
    main ENDP 
    END main