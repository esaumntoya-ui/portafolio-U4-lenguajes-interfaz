INCLUDE Irvine32.inc

.data
aviso        BYTE "Aviso: presione una tecla para continuar",0
mensajeInicio BYTE "Mensaje de inicio",0
reemplazo    BYTE "Texto de reemplazo",0

.code
main PROC
    ;COLOR A LA CONSOLA Y TEXTO INICIAL.
    mov eax, yellow + (0001b*16)
    call SetTextColor
    call Clrscr

    mov edx, OFFSET aviso
    call WriteString
    call ReadChar

    mov dl, 60
    mov dh, 20
    call Gotoxy

    mov edx, OFFSET mensajeInicio
    call WriteString
    call ReadChar

    mov dl, 61
    mov dh, 20
    call Gotoxy
    call ReadChar

    mov eax, red + (black*16)
    call SetTextColor
    call ReadChar

    mov edx, OFFSET reemplazo
    call WriteString
    call ReadChar
    exit

main ENDP

END main
