
extrn ExitProcess: PROC   
.data
.code
Start PROC
	xor rax,rax
	xor rbx,rbx
	xor rcx,rcx
		
	mov rax,0
	call silniaiter
	jmp koniec

silniaiter:
	cmp eax, 1 
	jbe jeden
	mov rcx,1
	mov rbx,rax
	mov rax,1
	cmp rcx,rbx
	je kon
forr:
	
	cmp rcx,rbx	
	jg kon
	mul rcx
	inc rcx
	jmp forr

kon:

ret

jeden:
mov rax, 1
ret
koniec:

  call ExitProcess
Start ENDP
End