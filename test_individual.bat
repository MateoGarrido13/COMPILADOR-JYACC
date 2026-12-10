@echo off
setlocal EnableExtensions

rem Compila, ensambla y enlaza un archivo .txt con MASM32.
rem Usar desde PowerShell o cmd:
rem   .\test_individual.bat test\tp2\generales\aritmetica.txt
rem Para cambiar MASM32: set MASM_DIR=C:\masm32 & .\test_individual.bat ruta\al\test.txt

cd /d "%~dp0"

if "%~1"=="" goto uso
if not "%~2"=="" goto uso

set "fuente=%~1"
set "fuente=%fuente:/=\%"

if /I not "%fuente:~-4%"==".txt" (
  echo El archivo debe tener extension .txt: %fuente%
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

if not defined MASM_DIR set "MASM_DIR=C:\masm32"
if "%MASM_DIR:~-1%"=="\" set "MASM_DIR=%MASM_DIR:~0,-1%"
set "ML_EXE=%MASM_DIR%\bin\ml.exe"
set "LINK_EXE=%MASM_DIR%\bin\link.exe"

if not exist "%ML_EXE%" goto falta_masm
if not exist "%LINK_EXE%" goto falta_masm

if not defined INCLUDE set "INCLUDE=%MASM_DIR%\include"
if not defined LIB set "LIB=%MASM_DIR%\lib"

set "base=%fuente:~0,-4%"
set "asm=%base%.asm"
set "obj=%base%.obj"
set "exe=%base%.exe"

del /q "%obj%" "%exe%" 2>nul

".\compilador.exe" "%fuente%" >nul 2>&1
if errorlevel 1 goto asm_skip
if not exist "%asm%" goto asm_skip

"%ML_EXE%" /c /coff /nologo "/Fo%obj%" "%asm%" >nul 2>&1
if errorlevel 1 goto obj_skip
if not exist "%obj%" goto obj_skip

"%LINK_EXE%" /nologo /SUBSYSTEM:CONSOLE "/OUT:%exe%" "%obj%" >nul 2>&1
if errorlevel 1 goto exe_skip
if not exist "%exe%" goto exe_skip

echo OK         %exe%
echo Listo: asm=1 obj=1 exe=1 omitidos/fallidos=0
exit /b 0

:uso
echo Uso: %~nx0 ruta\al\archivo.txt
exit /b 1

:falta_masm
echo Faltan ml.exe/link.exe en %MASM_DIR%\bin (definir MASM_DIR para cambiar)
exit /b 1

:asm_skip
echo ASM  SKIP  %fuente%
echo Listo: asm=0 obj=0 exe=0 omitidos/fallidos=1
exit /b 1

:obj_skip
echo OBJ  SKIP  %asm%
echo Listo: asm=1 obj=0 exe=0 omitidos/fallidos=1
exit /b 1

:exe_skip
echo EXE  SKIP  %obj%
echo Listo: asm=1 obj=1 exe=0 omitidos/fallidos=1
exit /b 1
