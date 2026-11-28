# Practicas de Ensamblador

![Lenguaje](https://img.shields.io/badge/Lenguaje-Ensamblador%20x86-blue)
![Libreria](https://img.shields.io/badge/Libreria-Irvine32-green)
![Plataforma](https://img.shields.io/badge/Plataforma-Windows-lightgrey)

Repositorio con las practicas de lenguaje ensamblador (x86 de 32 bits) usando la libreria **Irvine32**.

## Estructura del repositorio

```
.
├── README.md
├── practica1.asm
├── practica2.1.asm
├── practica2.2.asm
└── practica3.asm
```

## Contenido

| Archivo | Descripcion |
|---|---|
| `practica1.asm` | Cambia los colores de la pantalla, escribe ABCD en una posicion y despues escribe XY encima con otro color. |
| `practica2.1.asm` | Procedimiento `Sumar` en ensamblador. Recibe dos numeros con signo, los suma y regresa el resultado en EAX. |
| `practica2.2.asm` | Programa en C que llama al procedimiento `Sumar` y muestra el resultado. |
| `practica3.asm` | Muestra las unidades disponibles del sistema y se actualiza al presionar una tecla. |

## Descripcion de cada practica

### Practica 1 - Colores y posicion del cursor

- Pone el texto en verde sobre fondo amarillo y limpia la pantalla.
- Usa `Gotoxy` para mover el cursor a una posicion de la pantalla.
- Escribe "ABCD" y despues escribe "XY" encima con otro color (magenta sobre fondo blanco).
- Resultado final en pantalla: **AXYD**

### Practica 2 - Ensamblador y C trabajando juntos

- **2.1:** el procedimiento `Sumar` esta hecho en ensamblador y recibe dos valores de tipo `SDWORD`.
- **2.2:** el programa en C declara la funcion con `_stdcall`, la llama con los valores 40 y 20 y muestra el resultado.

Salida esperada:

```
Resultado: 60
```

### Practica 3 - Unidades del sistema

- Usa la funcion `GetLogicalDrives` de Windows, que regresa una mascara de bits donde cada bit encendido es una unidad.
- Recorre la mascara bit por bit y muestra las letras de las unidades que existen.
- Al conectar o retirar una USB y presionar una tecla, la lista se actualiza.
- Con la tecla **ESC** se termina el programa.

## Requisitos

- Windows
- Visual Studio con MASM
- Libreria Irvine32 instalada y configurada

## Como ejecutar

1. Abrir un proyecto de ensamblador en Visual Studio configurado con Irvine32.
2. Agregar el archivo `.asm` que se quiera probar.
3. Compilar y ejecutar.
4. Para la practica 2, agregar al mismo proyecto el archivo de ensamblador y el de C para que se enlacen.

## Autor

[danielcrakvega-cpu](https://github.com/danielcrakvega-cpu)
