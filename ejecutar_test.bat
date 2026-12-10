@echo off
setlocal EnableExtensions

rem Compila, muestra errores/tercetos/tabla de simbolos, ensambla, enlaza y ejecuta.
rem Usar desde PowerShell o cmd:
rem   .\ejecutar_test.bat test\tp2\generales\aritmetica.txt
rem Tambien acepta la ruta de un .exe: usa el .txt del mismo nombre.
rem Para cambiar MASM32: set MASM_DIR=C:\masm32 & .\ejecutar_test.bat ruta\al\test.txt

cd /d "%~dp0"

if "%~1"=="" goto uso
if not "%~2"=="" goto uso

set "fuente=%~1"
set "fuente=%fuente:/=\%"

if /I "%fuente:~-4%"==".exe" set "fuente=%fuente:~0,-4%.txt"

if /I not "%fuente:~-4%"==".txt" (
  echo El archivo debe tener extension .txt o .exe: %fuente%
  exit /b 1
)
if not exist "%fuente%" (
  echo No existe el archivo: %fuente%
  exit /b 1
)
if not exist "compilador.exe" (
  echo Falta compilador.exe en %CD%
  exit /b 1
)

set "base=%fuente:~0,-4%"
set "asm=%base%.asm"
set "obj=%base%.obj"
set "exe=%base%.exe"

rem Evitar ensamblar o ejecutar artefactos de una compilacion anterior.
del /q "%asm%" "%obj%" "%exe%" 2>nul

".\compilador.exe" "%fuente%"
if errorlevel 1 goto compilacion_fallida
if not exist "%asm%" goto sin_asm

if not defined MASM_DIR set "MASM_DIR=C:\masm32"
if "%MASM_DIR:~-1%"=="\" set "MASM_DIR=%MASM_DIR:~0,-1%"
set "ML_EXE=%MASM_DIR%\bin\ml.exe"
set "LINK_EXE=%MASM_DIR%\bin\link.exe"

if not exist "%ML_EXE%" goto falta_masm
if not exist "%LINK_EXE%" goto falta_masm

if not defined INCLUDE set "INCLUDE=%MASM_DIR%\include"
if not defined LIB set "LIB=%MASM_DIR%\lib"

"%ML_EXE%" /c /coff /nologo "/Fo%obj%" "%asm%" >nul 2>&1
if errorlevel 1 goto ensamblado_fallido
if not exist "%obj%" goto ensamblado_fallido

"%LINK_EXE%" /nologo /SUBSYSTEM:CONSOLE "/OUT:%exe%" "%obj%" >nul 2>&1
if errorlevel 1 goto enlace_fallido
if not exist "%exe%" goto enlace_fallido

echo.
echo === SALIDA DE EJECUCION ===
"%exe%"
set "estado=%ERRORLEVEL%"
echo.
echo === FIN DE EJECUCION (codigo %estado%) ===
exit /b %estado%

:uso
echo Uso: %~nx0 ruta\al\archivo.txt
exit /b 1

:compilacion_fallida
echo.
echo COMPILACION FALLIDA: %fuente%
exit /b 1

:sin_asm
echo.
echo No se genero %asm%: la compilacion tiene errores.
exit /b 1

:falta_masm
echo.
echo Faltan ml.exe/link.exe en %MASM_DIR%\bin (definir MASM_DIR para cambiar)
exit /b 1

:ensamblado_fallido
echo.
echo ENSAMBLADO FALLIDO: %asm%
exit /b 1

:enlace_fallido
echo.
echo ENLACE FALLIDO: %obj%
exit /b 1
