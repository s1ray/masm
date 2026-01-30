    INCLUDE Irvine32.inc

.data
	inputFileName BYTE ".\source.txt", 0
	keyFileName BYTE ".\key.txt", 0
	outputFileName BYTE ".\encrypted.txt", 0
	buffer BYTE 693 DUP(?)
	outputBuffer BYTE 693 DUP(0)
.code
    main PROC
		call Randomize
		mov edx, OFFSET inputFileName
		call OpenInputFile
		mov ebx, eax ; помещаем дескриптор в ebx
		mov edx, OFFSET buffer
		mov ecx, LENGTHOF buffer
		call ReadFromFile
		mov eax, ebx
		call CloseFile
		
		mov ecx, LENGTHOF outputBuffer
		mov esi, 0
		L1:
			mov al, 95
			call RandomRange
			add eax, 32
			mov [outputBuffer + esi * TYPE outputBuffer], al
			inc esi
		loop L1
		mov edx, OFFSET keyFileName
		call CreateOutputFile
		mov ebx, eax
		mov edx, OFFSET outputBuffer
		mov ecx, LENGTHOF outputBuffer
		call WriteToFile
		mov eax, ebx
		call CloseFile
		mov ecx, 346
		mov esi, 1
		L2:
			mov dl, [buffer + esi * TYPE buffer]
			sub dl, [outputBuffer + esi * TYPE outputBuffer]
			mov [buffer + esi * TYPE buffer], dl
			add esi, 2 * TYPE buffer
		loop L2
		mov edx, OFFSET outputFileName
		call CreateOutputFile
		mov ebx, eax
		mov edx, OFFSET buffer
		mov ecx, LENGTHOF buffer
		call WriteToFile
		mov eax, ebx
		call CloseFile
    exit
    main ENDP
	
    END main