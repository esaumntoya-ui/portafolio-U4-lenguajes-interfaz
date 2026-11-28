#include <stdio.h>

/*llamado del procedimioento de ensamblador*/
int _stdcall sumar(int primero, int segundo);

int main(void) {
	int primero = 40;
	int segundo = 20;

	int resultado = sumar(primero, segundo);
	printf("Resultado: %d", resultado);
	return 0;
}