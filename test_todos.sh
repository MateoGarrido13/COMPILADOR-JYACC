#!/usr/bin/env bash
# Compila, ensambla y enlaza todos los .txt bajo test/ con MASM32.
# Ejecutar desde Git Bash / MSYS2 en la carpeta del proyecto:
#   ./test_todos.sh
# Para cambiar MASM32: MASM_DIR=/c/masm32 ./test_todos.sh

set -u
cd "$(dirname "$0")" || exit 1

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

ok_asm=0; ok_obj=0; ok_exe=0; fallidos=0

while IFS= read -r -d '' fuente; do
  base="${fuente%.txt}"
  asm="$base.asm"
  obj="$base.obj"
  exe="$base.exe"

  rm -f "$obj" "$exe"

  if ! ./compilador.exe "$fuente" >/dev/null 2>&1 || [[ ! -f "$asm" ]]; then
    echo "ASM  SKIP  $fuente"
    fallidos=$((fallidos + 1))
    continue
  fi
  ok_asm=$((ok_asm + 1))

  if ! MSYS_NO_PATHCONV=1 "$ML" /c /coff /nologo "/Fo$(winpath "$obj")" "$(winpath "$asm")" >/dev/null 2>&1 || [[ ! -f "$obj" ]]; then
    echo "OBJ  SKIP  $asm"
    fallidos=$((fallidos + 1))
    continue
  fi
  ok_obj=$((ok_obj + 1))

  if ! MSYS_NO_PATHCONV=1 "$LINK" /nologo /SUBSYSTEM:CONSOLE "/OUT:$(winpath "$exe")" "$(winpath "$obj")" >/dev/null 2>&1 || [[ ! -f "$exe" ]]; then
    echo "EXE  SKIP  $obj"
    fallidos=$((fallidos + 1))
    continue
  fi
  ok_exe=$((ok_exe + 1))
  echo "OK         $exe"
done < <(find test -type f -name '*.txt' -print0)

echo "Listo: asm=$ok_asm obj=$ok_obj exe=$ok_exe omitidos/fallidos=$fallidos"
