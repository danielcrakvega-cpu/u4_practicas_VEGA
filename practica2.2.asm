#include <stdio.h>

/*llamado del procedimiento de ensamblador*/

/* declaro la funcion Sumar que esta escrita en ensamblador y recibe dos enteros */
int _stdcall Sumar(int valor1, int valor2);

int main(void) {
	/* guardo el primer numero en una variable */
	int valor1 = 40;
	/* guardo el segundo numero en otra variable */
	int valor2 = 20;

	/* llamo a la funcion de ensamblador y guardo lo que regresa */
	int resultado = Sumar(valor1, valor2);

	/* muestro el resultado en pantalla */
	printf("Resultado: %d\n", resultado);
	/* termino el programa sin errores */
	return 0;
}
