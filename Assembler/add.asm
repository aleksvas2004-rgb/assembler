
extrn ExitProcess: PROC   
.data
.code
Start PROC
;add
  xor bx,bx
  mov bx,10
  add bx,20
;sub
  xor bx,bx
  mov bx,20
  sub bx,5
;mul
  xor bx,bx
  xor ax,ax
  mov bx,2
  mov ax,4	
  mul bx
;div
  xor bx,bx
  xor ax,ax
  mov bx,2
  mov ax,4
  div bx	
;adc
  xor al,al
  mov al,255
  adc al,1
;sbb	
  xor al,al
  mov al,11
  sbb al,12
;sal
  xor rax,rax
  mov rax,10
  sal rax,2
;sar
  xor rax,rax
  mov rax,10
  sar rax,2
Start ENDP
End