INCLUDE Irvine32.inc
   
   GetLogicalDrives PROTO STDCALL

   .data
   ; texto que sale arriba de la pantalla
   titulo BYTE "UNIDADES DISPONIBLES", 0
   ; mensaje que indica como actualizar la lista
   aviso BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR", 0
   ; mensaje que indica como salir
   salida BYTE "PRESIONE ESC PARA TERMINAR", 0
   
   ; Definimos la cadena como "A:\" para que WriteString imprima la letra seguida de ":\"
   ; la letra A es la que se va cambiando para probar cada unidad
   unidad BYTE "A:\", 0
   ; aqui guardo el numero que me da windows con las unidades
   mascara DWORD ?
   
   ; mensaje por si falla la lectura de las unidades
   msgError BYTE "Error al leer las unidades del sistema.", 0

   .code
   main PROC
   ; aqui empieza el programa y tambien se regresa cuando se actualiza
   Actualizar:
       ; limpio la pantalla para empezar de nuevo
       call Clrscr
       
       ; Mostrar título
       ; escribo el titulo y dejo dos lineas vacias
       mov edx, OFFSET titulo
       call WriteString
       call Crlf
       call Crlf

       ; Obtener las unidades lógicas activas (retorna máscara en EAX)
       ; le pido a windows las unidades, cada bit prendido es una unidad
       INVOKE GetLogicalDrives
       ; si regresa cero es que hubo un error
       cmp eax, 0
       je ErrorLectura

       ; guardo el numero en la variable para poder irlo recorriendo
       mov mascara, eax
       mov unidad, 'A'          ; Reiniciar la letra a 'A' al actualizar

   ; en esta parte reviso una unidad a la vez
   Revisar:
       ; Verificar si el bit menos significativo de la máscara está activo (1 = unidad existe)
       ; reviso si el ultimo bit es 1, eso quiere decir que la unidad existe
       test mascara, 1
       jz Siguiente             ; Si es 0 (no existe), saltar a Siguiente

       ; Mostrar la unidad actual (ej. "A:\")
       ; si existe la escribo en pantalla y bajo de linea
       mov edx, OFFSET unidad
       call WriteString
       call Crlf

   ; aqui paso a revisar la siguiente letra
   Siguiente:
       shr mascara, 1           ; Desplazar la máscara a la derecha para evaluar la siguiente letra
       inc unidad               ; Pasar a la siguiente letra del alfabeto (B, C, D...)

       ; comparo la letra actual con la Z
       cmp unidad, 'Z'          ; Verificar si ya pasamos de la 'Z'
       jbe Revisar              ; Si es menor o igual a 'Z', continuar el ciclo

       ; ya termine con todas las letras, muestro los mensajes de abajo
       call Crlf
       mov edx, OFFSET aviso
       call WriteString
       call Crlf
       mov edx, OFFSET salida
       call WriteString
       call Crlf

   ; aqui espero a que el usuario haga algo
   Esperar:
       ; Esperar que se presione una tecla (queda guardada en AL)
       ; me quedo esperando una tecla
       call readChar
       
       ; Comprobar si la tecla presionada es ESC (código ASCII 27 / 1Bh)
       ; reviso si la tecla fue ESC
       cmp al, 27
       je Salir                 ; Si es ESC, terminamos el programa
       
       ; Si es cualquier otra tecla diferente a ESC, volvemos a actualizar
       ; si fue otra tecla, vuelvo a empezar para ver las unidades de nuevo
       jmp Actualizar

   ; aqui llego si hubo un error al leer las unidades
   ErrorLectura:
       ; muestro el mensaje de error
       mov edx, OFFSET msgError
       call WriteString
       call Crlf

   ; aqui termina el programa
   Salir:
       ; salgo del programa
       exit

   main ENDP
   END main
