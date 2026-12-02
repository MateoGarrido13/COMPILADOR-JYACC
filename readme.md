# Compilador - Grupo 43

Compilador desarrollado para la materia Compiladores e Intérpretes, de la carrera Ingeniería en Sistemas de la Facultad de Ciencias Exactas de la UNICEN.

El programa lee un archivo fuente del lenguaje definido en los trabajos prácticos de la cursada 2026 y encadena el analizador léxico del TP1 con el analizador sintáctico del TP2. El léxico reconoce los tokens con una matriz de transiciones. El sintáctico es un parser LALR(1) generado con BYACC/J a partir de la gramática del grupo. La salida por consola incluye los errores de compilación, la representación intermedia (tercetos) y la tabla de símbolos. El `.asm` se escribe solo cuando la compilación no tiene errores.

Los temas particulares del grupo son los enteros `ulongint`, los reales `doublef`, las cadenas de una línea, los comentarios multilínea, la sentencia `repeat`/`while`, la asignación de expresiones dentro de expresiones, el orden de evaluación de los parámetros, las enumeraciones, las clases, el acceso a atributos con punto, la herencia múltiple con prefijo y la conversión explícita `todf`.

---

## Cómo compilar un fuente hasta `.exe` (Windows / MASM32)

Este es el procedimiento completo de uso de la entrega. **No hace falta compilar el compilador ni instalar un JDK**: el paquete incluye `compilador.exe` en la raíz.

### Requisitos

- Windows.
- MASM32 instalado en `C:\masm32` (`ml.exe`, `link.exe`, `masm32rt.inc`, `msvcrt.lib`, `kernel32.lib`).
- `compilador.exe` en la carpeta de trabajo.
- El JRE portátil incluido en `jre/`; el `.exe` lo usa automáticamente. No instalar Java.
- Archivo fuente `.txt` codificado en UTF-8.

El JRE incluido es Eclipse Temurin 17 (Adoptium).

En PowerShell, anteponé `.\` al nombre del ejecutable (`.\compilador.exe`). En `cmd` no hace falta.

### Paso 1: generar el `.asm`

```bat
compilador.exe test\tp2\generales\aritmetica.txt
```

El compilador escribe `test\tp2\generales\aritmetica.asm`, al lado del fuente. Si el fuente tiene errores léxicos, sintácticos o semánticos, **no se genera el `.asm`**; primero hay que corregir esos errores.

El compilador genera únicamente el `.asm`. El `.obj` lo genera MASM32 en el paso siguiente; ejecutar `compilador.exe` por sí solo no crea un `.obj`.

### Paso 2: ensamblar el `.asm`

```bat
C:\masm32\bin\ml.exe /c /coff /nologo /Fotest\tp2\generales\aritmetica.obj test\tp2\generales\aritmetica.asm
```

Resultado: `test\tp2\generales\aritmetica.obj`. La opción `/Fo` fija la ubicación del objeto; sin ella, MASM32 lo deja en el directorio de trabajo actual.

Si `ml.exe` no encuentra `masm32rt.inc`, configurar antes:

```bat
set INCLUDE=C:\masm32\include
set LIB=C:\masm32\lib
```

### Paso 3: linkear el `.obj`

```bat
C:\masm32\bin\link.exe /nologo /SUBSYSTEM:CONSOLE /OUT:test\tp2\generales\aritmetica.exe test\tp2\generales\aritmetica.obj
```

Resultado: `test\tp2\generales\aritmetica.exe`.

### Paso 4: ejecutar

```bat
test\tp2\generales\aritmetica.exe
```

### Ejemplo completo

`test\tp2\generales\aritmetica.txt`:

```
prog
ulongint a, b, c;
begin
    a := 10$ul;
    b := 3$ul;
    c := 2$ul;
    pout(a + b * c);
end
```

Salida esperada de `test\tp2\generales\aritmetica.exe`:

```
16
```

Secuencia resumida:

```bat
compilador.exe test\tp2\generales\aritmetica.txt
C:\masm32\bin\ml.exe /c /coff /nologo /Fotest\tp2\generales\aritmetica.obj test\tp2\generales\aritmetica.asm
C:\masm32\bin\link.exe /nologo /SUBSYSTEM:CONSOLE /OUT:test\tp2\generales\aritmetica.exe test\tp2\generales\aritmetica.obj
test\tp2\generales\aritmetica.exe
```

El `.asm` se genera al lado del `.txt`; incluirlo en el paquete que se entregue. El `.obj` y el `.exe` se obtienen con los dos comandos de MASM32 de arriba; también pueden incluirse ya generados.

### Scripts de pruebas y generacion de ejecutables

`test_individual.sh` y `test_todos.sh` automatizan los pasos 1 a 3 descritos arriba: compilador a `.asm`, MASM32 a `.obj` y linker a `.exe`. Se ejecutan desde Git Bash / MSYS2, usan MASM32 instalado en `C:\masm32` por defecto y aceptan `MASM_DIR` para cambiar esa ubicacion. Los archivos generados quedan al lado de cada fuente; estos scripts no ejecutan los `.exe`.

#### `test_individual.sh`

Procesa un solo fuente. Requiere exactamente una ruta a un archivo `.txt` existente; puede ser relativa a la carpeta del proyecto o absoluta en formato Git Bash (por ejemplo, `/c/...`):

```bash
./test_individual.sh test/tp2/generales/aritmetica.txt
```

Primero valida el argumento y que `compilador.exe`, `ml.exe` y `link.exe` esten disponibles. Luego elimina los `.obj` y `.exe` anteriores de ese fuente y ejecuta, en orden, el compilador, el ensamblador y el linker. Si una etapa falla, informa la etapa con `SKIP`, muestra el resumen y termina con codigo de salida distinto de cero.

#### `test_todos.sh`

Busca recursivamente todos los archivos `.txt` bajo `test/` y aplica a cada uno las mismas tres etapas:

```bash
./test_todos.sh
```

Antes de procesar cada fuente elimina sus `.obj` y `.exe` anteriores. Si una etapa falla, marca ese fuente como `SKIP` y continua con los demas; al final informa cuántos `.asm`, `.obj` y `.exe` genero y el total de fallos u omisiones. Como `test/` incluye casos invalidos, algunos `ASM SKIP` son esperables. Los fallos por fuente se muestran en el resumen, pero no hacen que el script termine con un codigo de salida global distinto de cero.

#### `ejecutar_test.sh`

Procesa un unico fuente, muestra por consola los errores de compilación, los tercetos y la tabla de símbolos, y luego ejecuta el `.exe` generado precedido por el encabezado `=== SALIDA DE EJECUCIÓN ===`:

```bash
./ejecutar_test.sh test/tp2/generales/aritmetica.txt
./ejecutar_test.sh test/tp2/generales/aritmetica.exe
```

Si la compilación tiene errores, no se genera el `.asm` y el script no ejecuta ningún `.exe`. Si falla el ensamblado o el enlace, informa la etapa y tampoco ejecuta.

Los scripts de generación `test_individual.sh` y `test_todos.sh` ocultan la salida detallada del compilador, MASM y linker, por lo que `SKIP` identifica la etapa fallida, pero no muestra el mensaje de error de esa herramienta. Para cambiar la ubicacion de MASM32:

```bash
MASM_DIR=/c/masm32 ./test_todos.sh
MASM_DIR=/c/masm32 ./test_individual.sh test/tp2/generales/aritmetica.txt
```

Las rutas de los tests que generaron un ejecutable, agrupadas por carpeta, están en tests_con_exe.md.

---

## Requisitos para correrlo

Ver la sección [Cómo compilar un fuente hasta `.exe`](#cómo-compilar-un-fuente-hasta-exe-windows--masm32). El paquete incluye `compilador.exe`, `compilador.jar` y el JRE en `jre/`. **No hace falta un JDK ni compilar los fuentes Java.**

## Cómo correrlo

Desde la carpeta que contiene `compilador.exe`:

```bat
compilador.exe test\tp2\generales\aritmetica.txt
```

El argumento es la ruta del archivo fuente. Si no se pasa ninguno, el programa busca `input.txt` en la carpeta actual. Para obtener `.obj` y `.exe`, continuar con los Pasos 2 a 4 de la sección de compilación.

El repositorio incluye la carpeta `test`, con casos de prueba en archivos de texto:

- `test/tp1/` cubre el analizador léxico: constantes `ulongint` y `doublef` (dentro y fuera de rango, y los formatos del real), identificadores, palabras reservadas, cadenas y comentarios, tanto válidos como inválidos.
- `test/tp2/` cubre el analizador sintáctico. En `generales/` hay un programa válido y los errores sintácticos previstos, como la falta de nombre de programa, de `begin`, de `end`, de `;` o de paréntesis. El resto agrupa la estructura de `if`/`begin`/`end` y las verificaciones de los temas del grupo: `repeat`/`while`, asignación en expresiones, orden de evaluación, enumeraciones, atributos y herencia, y la conversión `todf`.

Cualquier archivo de esa carpeta se puede pasar como argumento. Por ejemplo:

```bat
compilador.exe test\tp1\verificacion_constantes_ulongint\limites_validos.txt
compilador.exe test\semantica\estructuras\01_repeat_simple.txt
```
