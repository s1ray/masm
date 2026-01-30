    INCLUDE Irvine32.inc

.data
	snakeLength BYTE 5
	consoleHeight BYTE 30
	consoleWidth BYTE 121
	colorsNumber DWORD 15
	currentPositionY BYTE 0
	currentPositionX BYTE 0
.code
    main PROC
		call ClrScr
		call Randomize
		mov cl, 1
		main_loop:
			cmp cl, 0 ;делаем бесконечный цикл
			jz endwhile
			
			
			mov eax, 0
			mov al, consoleWidth
			call RandomRange
			mov currentPositionX, al
			mov dh, 0
			mov currentPositionY, dh
			
			appearance:
				mov bh, snakeLength	; помещаем в bh положение змейки когда она выползет из-за края консоли
				cmp currentPositionY, bh ; сравниваем текущее положение змейки и высоту когда змейка полностью выползет
				jz continue
				
				call printSymbol
				
				inc currentPositionY
				jmp appearance
				
			continue:
				mov bh, consoleHeight
				cmp currentPositionY, bh
				jz eraseSnake
				
				call eraseSymbol
				call printSymbol
				
				inc currentPositionY
				jmp continue
				
			eraseSnake:
				mov bh, snakeLength
				add bh, consoleHeight
				cmp bh, currentPositionY
				jz main_loop
				
				call eraseSymbol
				
				mov eax, 200
				call Delay
				inc currentPositionY
				jmp eraseSnake
				
		endwhile:
			mov bl, 0
    exit
    main ENDP
	
	printSymbol PROC
		mov dh, currentPositionY
		mov dl, currentPositionX
		call GotoXY
		mov eax, colorsNumber
		call RandomRange ; в al находится цвет символа
		add al, 1
		call setTextColor ; установили цвет символа
		mov eax, 94
		call RandomRange
		add eax, 33
		call WriteChar
		mov eax, 200
		call Delay
		ret
	printSymbol ENDP
		
	eraseSymbol PROC
		mov dh, currentPositionY
		sub dh, 5
		mov dl, currentPositionX
		call GotoXY
		mov al, ' '
		call WriteChar
		ret
	eraseSymbol ENDP
	
    END main