@echo off
setlocal EnableExtensions

rem Compila, ensambla y enlaza todos los .txt bajo test/ con MASM32.
rem Usar desde PowerShell o cmd:
rem   .\test_todos.bat
rem Para cambiar MASM32: set MASM_DIR=C:\masm32 & .\test_todos.bat

cd /d "%~dp0"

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

set "ok_asm=0"
set "ok_obj=0"
set "ok_exe=0"
set "fallidos=0"

for /r "test" %%F in (*.txt) do call :procesar "%%F"

echo Listo: asm=%ok_asm% obj=%ok_obj% exe=%ok_exe% omitidos/fallidos=%fallidos%
exit /b 0

:procesar
set "fuente=%~1"
set "base=%fuente:~0,-4%"
set "asm=%base%.asm"
set "obj=%base%.obj"
set "exe=%base%.exe"

del /q "%obj%" "%exe%" 2>nul

".\compilador.exe" "%fuente%" >nul 2>&1
if errorlevel 1 goto asm_skip
if not exist "%asm%" goto asm_skip
set /a ok_asm+=1

"%ML_EXE%" /c /coff /nologo "/Fo%obj%" "%asm%" >nul 2>&1
if errorlevel 1 goto obj_skip
if not exist "%obj%" goto obj_skip
set /a ok_obj+=1

"%LINK_EXE%" /nologo /SUBSYSTEM:CONSOLE "/OUT:%exe%" "%obj%" >nul 2>&1
if errorlevel 1 goto exe_skip
if not exist "%exe%" goto exe_skip
set /a ok_exe+=1
echo OK         %exe%
goto :eof

:asm_skip
echo ASM  SKIP  %fuente%
set /a fallidos+=1
goto :eof

:obj_skip
echo OBJ  SKIP  %asm%
set /a fallidos+=1
goto :eof

:exe_skip
echo EXE  SKIP  %obj%
set /a fallidos+=1
goto :eof

:falta_masm
echo Faltan ml.exe/link.exe en %MASM_DIR%\bin (definir MASM_DIR para cambiar)
exit /b 1
