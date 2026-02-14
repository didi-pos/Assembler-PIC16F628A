		list p=16f628a
		__config(0x3f18)
		org 0h
		movlw 20h
		movwf 03h
		movlw 30h
		movwf 05h
		movlw 0h
		movwf 06h
		movwf 03h
		movlw 07h
		movwf 1fh
		
vini:	movf 05h,0
		movwf 20h
		movlw 0h
		xorwf 20h,0
		btfsc 03h,02
		goto punto1
		goto vini
		
num:	addwf 24h,0
		movwf 02h
		retlw 7eh
	    retlw 81h
	    retlw 81h
	    retlw 81h
	    retlw 7eh
	    retlw 00h
	    retlw 82h
	    retlw 0ffh
	    retlw 80h
	    retlw 00h
	    retlw 0e2h
	    retlw 91h
	    retlw 91h
	    retlw 91h
	    retlw 8eh
	    retlw 42h
	    retlw 81h
	    retlw 89h
	    retlw 89h
	    retlw 76h
	    retlw 1ch
	    retlw 12h
	    retlw 11h
	    retlw 0ffh
	    retlw 10h
	    retlw 4fh
	    retlw 89h
	    retlw 89h
	    retlw 89h
	    retlw 71h
	    retlw 7eh
	    retlw 89h
	    retlw 89h
	    retlw 89h
	    retlw 72h
	    retlw 01h
	    retlw 01h
	    retlw 0f1h
	    retlw 09h
	    retlw 07h
	    retlw 76h
	    retlw 89h
	    retlw 89h
	    retlw 89h
	    retlw 76h
	    retlw 4eh
	    retlw 91h
	    retlw 91h
	    retlw 91h
	    retlw 7eh 
	    
delay:  movlw .2
		movwf 24h
etiq6:	movlw .250
		movwf 25h
etiq5:	movlw .250
		movwf 26h
etiq4:	decf 26h,1
		btfss 03h,02
		goto etiq4
		decf 25h,1
		btfss 03h,02
		goto etiq5
		decf 24h,1
		btfss 03h,02
		goto etiq6
		return
	
punto1: movlw 04h
		movwf 21h
		movlw .0
		movwf 22h
		movwf 23h
		movwf 24h
etiq1:	incf 22h,1
		movlw .5
		addwf 24h,1
		call colum
		movlw .10
		xorwf 22h,0
		btfss 03h,02
		goto etiq1
etiq2:	decf 22h,1
		movlw .5
		subwf 23h,1
		subwf 23h,1
		subwf 24h,1
		call colum
		movf 22h,0
		btfss 03h,02
		goto etiq2
		goto vini
		
colum:	incf 23h,1
		call num
		movwf 25h
		movlw 0fh
		andwf 25h,0
		movwf 05h
		rlf 21h,1
		swapf 25h,1
		movlw 07h
		andwf 25h,0
		iorwf 21h,0
		movwf 06h
		call delay
		movf 24h,0
		xorwf 23h,0
		btfss 03h,02
		goto colum
		return
		end