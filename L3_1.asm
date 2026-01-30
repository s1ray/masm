    
    INCLUDE Irvine32.inc

.data
  mas1 WORD 6Eh, 55h, 4Dh, 3Ah, 5Fh, 7Bh, 2Eh, 8Ch, 59h, 16h, 0A2h, 0D3h, 7Eh, 82h
  mas2 WORD LENGTHOF mas1 DUP(0)
.code
    main PROC
    mov ecx, LENGTHOF mas1 ;записываем длину массива в ecx
    mov esi, 0
    call DumpRegs
    L1:
      mov edi, LENGTHOF mas1
      dec edi
      sub edi, esi
      mov ax, [mas1 + edi * TYPE mas1]
      sub ax, [mas1 + esi * TYPE mas1]
      mov [mas2 + edi * TYPE mas2], ax
      inc esi
    loop L1
    mov esi, OFFSET [mas2]
    mov ecx, LENGTHOF mas2
    mov ebx, TYPE mas2
    call DumpMem
    exit
    main ENDP
  
    END main