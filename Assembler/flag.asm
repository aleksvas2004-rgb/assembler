
extrn ExitProcess: PROC

extrn MessageBoxA: PROC
.data


.code
Start PROC
xor rax,rax
xor rbx,rbx
;flagi 
;cf  CY 
 xor al,al
 mov al,255
 add al,1
;af  AC
 xor ax,ax
 mov ax,15
 add ax,1
;sf PL
 xor al,al
 mov al,1
 sub al,2
;pf PE
 xor al,al
 mov al,7
 add al,1
 add al,1
;zf ZR
 xor al,al

;of OV
 xor al,al
 mov al,127
 add al,1

;jg-ja
xor al,al
xor bl,bl
mov al, 5
mov bl, 6
cmp bl, 7


  call ExitProcess
Start ENDP
End

