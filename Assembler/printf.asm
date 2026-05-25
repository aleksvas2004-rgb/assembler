; Sample x64 Assembly Program
; Chris Lomont 2009 www.lomont.org
;"C:\Program Files (x86)\Microsoft Visual Studio 10.0\VC\bin\amd64\ml64" %1.asm /Zd /Zi
; /link /subsystem:console /defaultlib:kernel32.lib /defaultlib:user32.lib /defaultlib:msvcrt.lib
; /entry:Start

extrn ExitProcess: PROC   ; external functions in system libraries
extrn printf: PROC
.data
caption db '64-bit hello!', 0
message db 'Hello World!', 0
fmt db '%s', 10, 0          ; The printf format, "\n",'0'

.code
Start PROC
  push rdi
  sub  rsp,28h      ; shadow space, aligns stack
  lea  rcx, message ; 
  lea  rdx,fmt ; 
  xor  rax, rax 
  call printf  ; call 
  xor  rax,rax
  mov  ecx, eax     ; uExitCode = MessageBox(...)
  pop  rdi
  call ExitProcess
Start ENDP
End