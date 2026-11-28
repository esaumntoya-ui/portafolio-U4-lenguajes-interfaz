.386
.model flat, stdcall

.data
option casemap:none
.code
sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD
mov eax, primero 
add eax, segundo 

ret
sumar ENDP



END