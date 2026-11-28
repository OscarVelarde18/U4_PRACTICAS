   INCLUDE Irvine32.inc

   GetLogicalDrives PROTO STDCALL

   .data
   titulo BYTE "UNIDADES DISPONIBLES", 0
   aviso BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR", 0
   salida BYTE "PRESIONE ESC PARA TERMINAR", 0
   errorMsg BYTE "ERROR AL LEER LAS UNIDADES", 0
   unidad BYTE "A:\", 0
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
       mov unidad, 65
   Revisar:
       test mascara, 1
       jz Siguiente

       mov edx, OFFSET unidad
       call WriteString
       call Crlf

   Siguiente:
       shr mascara, 1
       inc unidad
       cmp unidad, 90
       jbe Revisar

       call Crlf
       mov edx, OFFSET aviso
       call WriteString
       call Crlf
       mov edx, OFFSET salida
       call WriteString
       call Crlf

   Esperar:
       call ReadChar
       cmp al, 27          ; 27 = ESC
       je Terminar
       jmp Actualizar

   ErrorLectura:
       mov edx, OFFSET errorMsg
       call WriteString
       call Crlf
       call WaitMsg

   Terminar:
       exit
   main ENDP
   END main
