INCLUDE Irvine32.inc
   
   .data
   ; indico que se respeten mayusculas y minusculas en los nombres
   option casemap:none

   .code
   ; procedimiento publico que recibe dos numeros con signo
   Sumar PROC PUBLIC valor1:SDWORD, valor2:SDWORD
       ; copio el primer valor al registro eax
       mov eax, valor1
       ; le sumo el segundo valor al registro eax
       add eax, valor2

       ; regreso al programa que me llamo, el resultado queda en eax
       ret

   Sumar ENDP
   END
