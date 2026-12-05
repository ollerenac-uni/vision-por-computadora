@echo off
rem ============================================================
rem  Preparador para los experimentos de vision por computadora.
rem  Instala lo minimo necesario en Windows 10 u 11:
rem    1. Python 3.12 (solo si no hay un Python 3.10 a 3.13).
rem    2. MediaPipe, que trae consigo OpenCV.
rem  No pide permisos de administrador y se puede correr otra vez
rem  sin problema.
rem  Los textos van sin tildes para que se vean bien en la terminal.
rem ============================================================
setlocal EnableExtensions
title Preparar la computadora - Vision por computadora

set "PYEXE="
set "MEDIAPIPE=mediapipe==1.3.0"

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
if defined PYEXE goto tiene_python

echo       No encontre Python 3.10 a 3.13. Voy a instalar Python 3.12.
where winget >nul 2>&1
if errorlevel 1 goto sin_winget
winget install -e --id Python.Python.3.12 --accept-package-agreements --accept-source-agreements --override "/quiet InstallAllUsers=0 PrependPath=1 Include_launcher=1"
if exist "%LocalAppData%\Programs\Python\Python312\python.exe" set "PYEXE=%LocalAppData%\Programs\Python\Python312\python.exe"
if not defined PYEXE call :buscar_python
if not defined PYEXE goto fallo_python

:tiene_python
echo       Python listo: %PYEXE%
echo.
echo [2/3] Instalando MediaPipe y OpenCV. Esto es lo que mas tarda...
"%PYEXE%" -m pip install --user --disable-pip-version-check %MEDIAPIPE%
if errorlevel 1 goto fallo_pip

echo.
echo [3/3] Comprobando que todo funciona...
"%PYEXE%" -c "import mediapipe, cv2; print('      MediaPipe', mediapipe.__version__, 'y OpenCV', cv2.__version__, 'funcionan.')"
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
rem  Busca un Python 3.10 a 3.13 y guarda su ruta en PYEXE.
rem ---------------------------------------------------------------
:buscar_python
for %%V in (3.12 3.13 3.11 3.10) do call :probar_py %%V
if defined PYEXE exit /b 0
python -c "import sys; sys.exit(0 if sys.version_info[:2] in [(3,10),(3,11),(3,12),(3,13)] else 1)" >nul 2>&1
if errorlevel 1 exit /b 0
for /f "delims=" %%P in ('python -c "import sys; print(sys.executable)"') do set "PYEXE=%%P"
exit /b 0

:probar_py
if defined PYEXE exit /b 0
py -%1 -c "import sys" >nul 2>&1
if errorlevel 1 exit /b 0
for /f "delims=" %%P in ('py -%1 -c "import sys; print(sys.executable)"') do set "PYEXE=%%P"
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
pause
exit /b 1
