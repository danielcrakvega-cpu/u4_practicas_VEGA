INCLUDE Irvine32.inc

   .data

   ; mensaje que pide presionar una tecla
   aviso BYTE "Presione una tecla para continuar.", 0
   ; texto que se va a mostrar en pantalla
   mensajeInicio BYTE "ABCD", 0
   ; texto que se va a escribir encima del anterior
   reemplazo BYTE "XY", 0

   .code
   main PROC
       ; pongo el color verde de texto con fondo amarillo
       mov eax, green + (yellow*16)
       call setTextColor
       ; limpio la pantalla para que se vea el color de fondo
       call Clrscr

       ; muestro el mensaje de aviso
       mov edx, OFFSET aviso
       call WriteString
       ; espero a que el usuario presione una tecla
       call readChar

       ; muevo el cursor a la columna 60 y fila 20
       mov dl,60
       mov dh, 20
       call Gotoxy

       ; escribo el texto ABCD en esa posicion
       mov edx, OFFSET mensajeInicio
       call WriteString
       ; espero otra tecla
       call readChar

       ; muevo el cursor a la columna 61 y fila 20
       mov dl, 61
       mov dh, 20
       call Gotoxy
       ; espero otra tecla antes de escribir
       call readChar


       ; cambio el color a magenta con fondo blanco
       mov eax, 5 + (white*16)
       call setTextColor

       ; escribo XY encima del texto anterior
       mov edx, OFFSET reemplazo
       call WriteString 

       ; muevo el cursor a la siguiente linea
       mov dl, 61        ; misma columna donde quedo la Y
       mov dh, 21        ; fila de abajo de la 20
       call Gotoxy
   
       ; espero una tecla para terminar
       call readChar

       ; salgo del programa
       exit

   main ENDP
   END main
