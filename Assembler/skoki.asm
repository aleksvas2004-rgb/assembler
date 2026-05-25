; Sample x64 Assembly Program
; Chris Lomont 2009 www.lomont.org
extrn ExitProcess: PROC

extrn MessageBoxA: PROC
.data


.code
Start PROC

;jg-ja
	xor rax,rax
	mov al, 128
	cmp al, 4
	Jg wiekszy
	
	mov al,1
	jmp koniec
 
wiekszy: 
 	mov al, 15
	

;jl-jb
	xor rbx,rbx
	xor rax,rax
	mov al, 1
	mov bl, 255
	cmp al, bl
	Jl mniejszy
	mov al,1
	jmp koniec
 
mniejszy: 
 	mov al, 15
;je-jz
;w visualu je i jz dzialaja tak samo zf=1
	xor rbx,rbx
	xor rax,rax
	mov al, 1
	mov bl, 1
	sub al, bl
	je skok
	mov al,1
	jmp koniec
skok: 
 	mov al, 15
;jc
	xor rbx,rbx
	xor rax,rax
	mov al, 1
	mov bl, 2
	sub al, bl
	jc przen
	mov al,1
	jmp koniec
przen: 
 	mov al, 15
;jo
	xor al,al
 	mov al,127
 	add al,1
	jo przep
	mov al,1
	jmp koniec
przep: 
 	mov al, 15

koniec:

  call ExitProcess
Start ENDP
End

