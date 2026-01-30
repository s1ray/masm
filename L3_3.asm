    INCLUDE Irvine32.inc

.data
  I DWORD 3, 5, 12, 8, 2 ; I^2 * R * t
  R DWORD 10, 20, 5, 12, 25
  t DWORD 60, 100, 30, 80, 50
  result DWORD LENGTHOF I DUP(0)
.code
    main PROC
    mov ecx, LENGTHOF I
    mov esi, 0
    L1:
      mov ebx, ecx
      mov ecx, [I + esi * TYPE I]
      mov eax, 0
      mov edx, ecx
      L2:
        add eax, edx
      loop L2
      mov ecx, [R + esi * TYPE R]
      mov edx, 0
      L3:
        add edx, eax
      loop L3
      mov ecx, [t + esi * TYPE t]
      mov eax, 0
      L4:
        add eax, edx
      loop L4
      mov [result + esi * TYPE result], eax
      inc esi
      mov ecx, ebx
    loop L1
    mov esi, OFFSET [result]
    mov ecx, LENGTHOF result
    mov ebx, TYPE result
    call DumpMem
    exit
    main ENDP
  
    END main