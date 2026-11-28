INCLUDE Irvine32.inc
GetLogicalDrives PROTO STDCALL

.data
titulo BYTE "Unidades Disponibles", 0
aviso  BYTE "Conecta o quita la usb y presiona una tecla", 0
salir  BYTE "Presione ESC para terminar el programa", 0
error  BYTE "No se encontro ningun dispositivo", 0
unidad BYTE "A:\",0
mascara DWORD ?

.code
main PROC
Actualizar:
    call Clrscr

    mov edx, OFFSET titulo
    call WriteString
    call Crlf

    INVOKE GetLogicalDrives
    cmp eax, 0
    je ErrorLectura

    mov mascara, eax
    mov unidad, 'A'

Revisar:
    test mascara, 1
    jz Siguiente

    ; (el código continúa, pero no se alcanzó a ver en las fotos)

Siguiente:
ErrorLectura:
    exit

main ENDP

END main
