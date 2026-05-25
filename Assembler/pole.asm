
extrn ExitProcess: PROC

.data

.code
Start PROC
	xor rax,rax
	xor rbx,rbx
	xor rcx,rcx
	mov rbx,2	
	mov rcx,2
	call pole
	jmp koniec


pole PROC
	mov rax,rbx
	mul rcx
	ret
pole ENDP

koniec:
  call ExitProcess
Start ENDP
End

