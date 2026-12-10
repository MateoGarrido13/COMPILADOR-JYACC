#!/usr/bin/env bash
# Compila, ensambla y enlaza un archivo .txt con MASM32.
# Ejecutar desde Git Bash / MSYS2 en la carpeta del proyecto:
#   ./test_individual.sh test/tp2/generales/aritmetica.txt
# Para cambiar MASM32: MASM_DIR=/c/masm32 ./test_individual.sh ruta/al/test.txt

set -u
cd "$(dirname "$0")" || exit 1

if [[ $# -ne 1 ]]; then
  echo "Uso: $0 ruta/al/archivo.txt"
  exit 1
fi

fuente="$1"
if [[ "$fuente" != *.txt ]]; then
  echo "El archivo debe tener extension .txt: $fuente"
  exit 1
fi
if [[ ! -f "$fuente" ]]; then
  echo "No existe el archivo: $fuente"
  exit 1
fi

MASM_DIR="${MASM_DIR:-C:/masm32}"
ML="$MASM_DIR/bin/ml.exe"
LINK="$MASM_DIR/bin/link.exe"

if [[ ! -x ./compilador.exe ]]; then
  echo "Falta compilador.exe en $(pwd)"
  exit 1
fi
if [[ ! -x "$ML" || ! -x "$LINK" ]]; then
  echo "Faltan ml.exe/link.exe en $MASM_DIR/bin (MASM_DIR=... para cambiar)"
  exit 1
fi

# MASM necesita rutas Windows; cygpath existe en Git Bash/MSYS2.
winpath() {
  if command -v cygpath >/dev/null 2>&1; then
    cygpath -w "$1"
  else
    printf '%s' "$1"
  fi
}

export INCLUDE="${INCLUDE:-$MASM_DIR/include}"
export LIB="${LIB:-$MASM_DIR/lib}"

base="${fuente%.txt}"
asm="$base.asm"
obj="$base.obj"
exe="$base.exe"

rm -f "$obj" "$exe"

if ! ./compilador.exe "$fuente" >/dev/null 2>&1 || [[ ! -f "$asm" ]]; then
  echo "ASM  SKIP  $fuente"
  echo "Listo: asm=0 obj=0 exe=0 omitidos/fallidos=1"
  exit 1
fi

if ! MSYS_NO_PATHCONV=1 "$ML" /c /coff /nologo "/Fo$(winpath "$obj")" "$(winpath "$asm")" >/dev/null 2>&1 || [[ ! -f "$obj" ]]; then
  echo "OBJ  SKIP  $asm"
  echo "Listo: asm=1 obj=0 exe=0 omitidos/fallidos=1"
  exit 1
fi

if ! MSYS_NO_PATHCONV=1 "$LINK" /nologo /SUBSYSTEM:CONSOLE "/OUT:$(winpath "$exe")" "$(winpath "$obj")" >/dev/null 2>&1 || [[ ! -f "$exe" ]]; then
  echo "EXE  SKIP  $obj"
  echo "Listo: asm=1 obj=1 exe=0 omitidos/fallidos=1"
  exit 1
fi

echo "OK         $exe"
echo "Listo: asm=1 obj=1 exe=1 omitidos/fallidos=0"
