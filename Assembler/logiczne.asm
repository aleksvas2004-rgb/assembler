extrn ExitProcess: PROC  
extrn MessageBoxA: PROC
.data
.code
Start PROC
 ;and
 xor bx,bx
 xor dx,dx
 mov bx,10
 mov dx,12
 and bx,dx
 ;or
 xor bx,bx
 xor dx,dx
 mov bx,10
 mov dx,12
 or bx,dx
 ;xor
 xor bx,bx
 xor dx,dx
 mov bx,10
 mov dx,12
 xor bx,dx
 ;not
 xor bx,bx
 mov bx,10
 not bx
 ;neg
 xor bx,bx
 mov bx,10
 neg bx
 ;shr
 xor bx,bx
 mov bx,10
 shr bx,3
 ;shl
 xor bx,bx
 mov bx,10
 shl bx,3
 ;ror
 xor bl,bl
 mov bl,10
 ror bl,3
 ;rol
 xor bl,bl
 mov bl,10
 rol bl,3
 ;test
 xor bx,bx
 xor dx,dx
 mov bx,10
 mov dx,5
 test bx,dx
  call ExitProcess
Start ENDP
End