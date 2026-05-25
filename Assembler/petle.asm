; Sample x64 Assembly Program
; Chris Lomont 2009 www.lomont.org
extrn ExitProcess: PROC

extrn MessageBoxA: PROC
.data

.code
Start PROC

;for

xor rax,rax
mov al,0

forr:
	cmp al,5
	jge koniec
	inc al
	jmp forr

;while
	xor rax,rax
	mov al,5

whilee:
	cmp al,20
	jge koniec
	add al,5
	jmp whilee

;do while
	xor rax,rax
	mov al,5

dowhile:
	add al,5
	cmp al,20
	jge koniec
	jmp dowhile


;until
	xor rax,rax
	mov al,5

untill:
	cmp al,15
	jl dzialanie
	jmp koniec

dzialanie:
	add al,5
	jmp untill

;if
	xor rax,rax
	mov al,15
		
	cmp al,15
	jne iff
	jmp koniec
iff:
	mov al,10
	
koniec:
  call ExitProcess
Start ENDP
End

