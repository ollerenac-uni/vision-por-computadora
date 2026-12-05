# Visión por computadora con la cámara

Página previa a los experimentos: prepara una computadora con Windows y lleva a cada uno.

- Página: https://ollerenac-uni.github.io/vision-por-computadora/

## Preparar la computadora (una sola vez)

1. Descarga [`preparar.bat`](https://ollerenac-uni.github.io/vision-por-computadora/preparar.bat).
2. Ábrelo con doble clic. Si Windows muestra “Windows protegió su PC”, elige **Más información** y **Ejecutar de todas formas**.
3. Espera a que diga **LISTO**.

El preparador busca un Python 3.10 a 3.13 y, si no lo encuentra, instala Python 3.12 con `winget`. Luego instala MediaPipe (que trae OpenCV) y comprueba que arrancan. No pide permisos de administrador.

A mano equivale a instalar Python 3.12 y correr:

```bat
python -m pip install --user mediapipe==1.3.0
```

## Los experimentos

| Experimento | Qué hace | Repositorio |
|---|---|---|
| 1. [Conteo de dedos](https://ollerenac-uni.github.io/conteo-dedos/) | Muestras un número con los dedos y la computadora lo dice en voz alta, del cero al diez. | [código](https://github.com/ollerenac-uni/conteo-dedos) |
| 2. [Detector de somnolencia](https://ollerenac-uni.github.io/detector-somnolencia/) | Si cierras los ojos demasiado tiempo, la computadora te despierta. | [código](https://github.com/ollerenac-uni/detector-somnolencia) |
| 3. [Yan ken po](https://ollerenac-uni.github.io/yan-ken-po/) | Piedra, papel o tijera contra la computadora, usando solo la cámara. | [código](https://github.com/ollerenac-uni/yan-ken-po) |

Con la computadora preparada, cada experimento se corre así: descargar su ZIP, extraerlo y hacer doble clic en `correr.bat`.

## Estado de las pruebas

`preparar.bat` y los `correr.bat` todavía no fueron probados en una computadora con Windows. Conviene correrlos una vez en una máquina de prueba antes de la clase.
