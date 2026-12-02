#!/usr/bin/env bash
# Compila, muestra errores/tercetos/tabla de simbolos, ensambla, enlaza y ejecuta.
# Ejecutar desde Git Bash / MSYS2 en la carpeta del proyecto:
#   ./ejecutar_test.sh test/tp2/generales/aritmetica.txt
# Tambien acepta la ruta de un .exe: usa el .txt del mismo nombre.
# Para cambiar MASM32: MASM_DIR=/c/masm32 ./ejecutar_test.sh ruta/al/test.txt

set -u
cd "$(dirname "$0")" || exit 1

if [[ $# -ne 1 ]]; then
  echo "Uso: $0 ruta/al/archivo.txt"
  exit 1
fi

fuente="$1"
fuente="${fuente//\\//}"

if [[ "$fuente" == *.exe ]]; then
  fuente="${fuente%.exe}.txt"
fi

if [[ "$fuente" != *.txt ]]; then
  echo "El archivo debe tener extension .txt o .exe: $fuente"
  exit 1
fi
if [[ ! -f "$fuente" ]]; then
  echo "No existe el archivo: $fuente"
  exit 1
fi

if [[ ! -x ./compilador.exe ]]; then
  echo "Falta compilador.exe en $(pwd)"
  exit 1
fi

base="${fuente%.txt}"
asm="$base.asm"
obj="$base.obj"
exe="$base.exe"

# Evitar ensamblar o ejecutar artefactos de una compilacion anterior.
rm -f "$asm" "$obj" "$exe"

if ! ./compilador.exe "$fuente"; then
  echo
  echo "COMPILACION FALLIDA: $fuente"
  exit 1
fi

if [[ ! -f "$asm" ]]; then
  echo
  echo "No se genero $asm: la compilacion tiene errores."
  exit 1
fi

MASM_DIR="${MASM_DIR:-C:/masm32}"
ML="$MASM_DIR/bin/ml.exe"
LINK="$MASM_DIR/bin/link.exe"

if [[ ! -x "$ML" || ! -x "$LINK" ]]; then
  echo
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

unixpath() {
  if command -v cygpath >/dev/null 2>&1; then
    cygpath -u "$1"
  else
    printf '%s' "$1"
  fi
}

export INCLUDE="${INCLUDE:-$MASM_DIR/include}"
export LIB="${LIB:-$MASM_DIR/lib}"

if ! MSYS_NO_PATHCONV=1 "$ML" /c /coff /nologo "/Fo$(winpath "$obj")" "$(winpath "$asm")" >/dev/null 2>&1 \
    || [[ ! -f "$obj" ]]; then
  echo
  echo "ENSAMBLADO FALLIDO: $asm"
  exit 1
fi

if ! MSYS_NO_PATHCONV=1 "$LINK" /nologo /SUBSYSTEM:CONSOLE \
    "/OUT:$(winpath "$exe")" "$(winpath "$obj")" >/dev/null 2>&1 \
    || [[ ! -f "$exe" ]]; then
  echo
  echo "ENLACE FALLIDO: $obj"
  exit 1
fi

echo
echo "=== SALIDA DE EJECUCIÓN ==="
ejecutable="$(unixpath "$exe")"
if [[ "$ejecutable" != */* ]]; then
  ejecutable="./$ejecutable"
fi
"$ejecutable"
estado=$?

echo
echo "=== FIN DE EJECUCIÓN (código $estado) ==="
exit "$estado"
