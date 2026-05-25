
extrn ExitProcess: PROC   
.data
.code
Start PROC
	xor rax,rax
	xor rbx,rbx
	xor rcx,rcx
		
	mov rax,5
	call silniarek
	jmp koniec

silniarek:
    cmp rax, 1          ; if (eax <= 1)
    jbe jeden     ; return 1

    push rax            ; zachowaj eax (n)
    dec rax             ; eax = eax - 1 (n - 1)
    call silniarek    ; wywołanie rekurencyjne
    mov rbx, rax        ; ebx = wynik factorial(n - 1)

    pop rax             ; przywróć n
    imul rax, rbx       ; eax = n * factorial(n - 1)
    ret

jeden:
    mov rax, 1
    ret

koniec:

  call ExitProcess
Start ENDP
End