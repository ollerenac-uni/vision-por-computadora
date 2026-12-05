@echo off
rem ============================================================
rem  Preparador para los experimentos de vision por computadora.
rem  Instala lo minimo necesario en Windows 10 u 11:
rem    1. Python 3.12 (solo si no hay un Python 3.10 a 3.13).
rem    2. MediaPipe, que trae consigo OpenCV.
rem  No pide permisos de administrador y se puede correr otra vez
rem  sin problema.
rem  Los textos van sin tildes para que se vean bien en la terminal.
rem
rem  Nota: este archivo nunca lee una ruta de carpeta desde la salida
rem  de otro programa. Windows usa una tabla de letras distinta segun
rem  el idioma, y una ruta con tildes (C:\Users\Jose con tilde) llega
rem  cambiada. Por eso se guarda el COMANDO que funciono, no su ruta.
rem ============================================================
setlocal EnableExtensions
title Preparar la computadora - Vision por computadora

set "PYCMD="
set "MEDIAPIPE=mediapipe==1.3.0"
set "PY312=%LocalAppData%\Programs\Python\Python312\python.exe"

echo.
echo ============================================================
echo   Preparador - Experimentos de vision por computadora
echo ============================================================
echo.
echo Este programa hace tres cosas:
echo   1. Busca Python en tu computadora. Si no esta, lo instala.
echo   2. Instala MediaPipe y OpenCV, las herramientas de los experimentos.
echo   3. Comprueba que todo funciona.
echo.
echo Necesita internet y puede tardar varios minutos.
echo.

echo [1/3] Buscando Python...
call :buscar_python
if defined PYCMD goto tiene_python

echo       No encontre Python 3.10 a 3.13 de 64 bits. Voy a instalar Python 3.12.
where winget >nul 2>&1
if errorlevel 1 goto sin_winget
winget install -e --id Python.Python.3.12 --source winget --accept-package-agreements --accept-source-agreements --override "/quiet InstallAllUsers=0 PrependPath=1 Include_launcher=1"
call :buscar_python
if not defined PYCMD goto fallo_python

:tiene_python
echo       Python listo. Se usa el comando: %PYCMD%
%PYCMD% --version
echo.
echo [2/3] Instalando MediaPipe y OpenCV. Esto es lo que mas tarda...
%PYCMD% -m pip install --user --disable-pip-version-check %MEDIAPIPE%
if errorlevel 1 goto fallo_pip

echo.
echo [3/3] Comprobando que todo funciona...
%PYCMD% -c "import mediapipe, cv2; print('      MediaPipe', mediapipe.__version__, 'y OpenCV', cv2.__version__, 'funcionan.')"
if errorlevel 1 goto fallo_import

echo.
echo ============================================================
echo   LISTO. Tu computadora ya puede correr los experimentos.
echo.
echo   Siguiente paso: vuelve a la pagina, descarga un experimento,
echo   extrae el ZIP y haz doble clic en correr.bat
echo ============================================================
echo.
pause
exit /b 0


rem ---------------------------------------------------------------
rem  Busca un Python 3.10 a 3.13 de 64 bits (MediaPipe no existe para
rem  32 bits) y guarda en PYCMD el comando que
rem  lo arranca. Prueba, en orden: el lanzador "py", el comando
rem  "python" y la carpeta donde se instala Python 3.12.
rem ---------------------------------------------------------------
:buscar_python
for %%V in (3.12 3.13 3.11 3.10) do call :probar_py %%V
if defined PYCMD exit /b 0
python -c "import struct, sys; sys.exit(0 if struct.calcsize('P') == 8 and sys.version_info[:2] in [(3,10),(3,11),(3,12),(3,13)] else 1)" >nul 2>&1
if not errorlevel 1 set "PYCMD=python"
if defined PYCMD exit /b 0
if not exist "%PY312%" exit /b 0
"%PY312%" -c "import struct, sys; sys.exit(0 if struct.calcsize('P') == 8 else 1)" >nul 2>&1
if not errorlevel 1 set PYCMD="%PY312%"
exit /b 0

:probar_py
if defined PYCMD exit /b 0
py -%1 -c "import struct, sys; sys.exit(0 if struct.calcsize('P') == 8 else 1)" >nul 2>&1
if not errorlevel 1 set "PYCMD=py -%1"
exit /b 0


rem ---------------------------------------------------------------
rem  Mensajes cuando algo falla.
rem ---------------------------------------------------------------
:sin_winget
echo.
echo No pude instalar Python automaticamente: esta computadora no tiene
echo el instalador de Windows (winget).
echo.
echo Hazlo a mano, toma dos minutos:
echo   1. Se va a abrir la pagina de descarga de Python.
echo   2. Descarga Python 3.12 para Windows de 64 bits.
echo   3. Al instalar, marca la casilla "Add python.exe to PATH".
echo   4. Vuelve a hacer doble clic en este preparador.
echo.
start "" "https://www.python.org/downloads/windows/"
goto termina_mal

:fallo_python
echo.
echo La instalacion de Python no termino bien.
echo Instalalo a mano desde https://www.python.org/downloads/windows/
echo marcando "Add python.exe to PATH", y vuelve a correr este preparador.
goto termina_mal

:fallo_pip
echo.
echo No se pudieron instalar las herramientas.
echo Revisa tu conexion a internet y vuelve a correr este preparador.
goto termina_mal

:fallo_import
echo.
echo Las herramientas se instalaron pero no arrancan.
echo Si el mensaje de arriba dice "DLL load failed", instala
echo "Microsoft Visual C++ Redistributable" desde:
echo   https://aka.ms/vs/17/release/vc_redist.x64.exe
echo y vuelve a correr este preparador.
goto termina_mal

:termina_mal
echo.
echo Si necesitas ayuda, toma una foto de esta ventana completa.
echo.
pause
exit /b 1
