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

En Windows se usan los scripts `.bat` desde PowerShell o `cmd`; no requieren Git Bash, MSYS2 ni cambiar la política de ejecución de PowerShell. Los `.sh` equivalentes quedan para Linux o Git Bash.

El pipeline de un caso es siempre el mismo. Los artefactos quedan al lado del `.txt` (mismo nombre, otra extensión). Git ignora `*.asm`, `*.obj` y `*.exe` de los tests; hay que regenerarlos. `compilador.exe` en la raíz sí está versionado.

```text
fuente.txt
    → compilador.exe          consola siempre: errores, (advertencias), tercetos, tabla de símbolos
    → fuente.asm              solo si no hay errores de compilación
    → ml.exe                  fuente.obj  solo si MASM acepta el .asm
    → link.exe                fuente.exe  solo si el link cierra
    → ejecutar el .exe        solo ejecutar_test.bat
```

El script principal es `ejecutar_test.bat`: listing completo del compilador y, si se genera el `.exe`, lo ejecuta. `test_individual.bat` y `test_todos.bat` solo llegan hasta el `.exe` (pasos 1 a 3) y ocultan esa salida. Se corren desde PowerShell o `cmd`, con MASM32 en `C:\masm32` por defecto (`MASM_DIR` para cambiarlo).

#### `ejecutar_test.bat`

Un solo caso, de punta a punta. Es el que conviene usar para ver el output detallado y la ejecución del programa. Acepta la ruta de un `.txt` o la de un `.exe` (usa el `.txt` del mismo nombre). Borra `.asm`, `.obj` y `.exe` previos. Muestra el listing del compilador y, si hay `.exe`, lo corre:

```bat
.\ejecutar_test.bat test\tp2\generales\aritmetica.txt
.\ejecutar_test.bat test\tp2\generales\aritmetica.exe
```

Consola de `compilador.exe`, en este orden:

```text
=== ERRORES DE COMPILACIÓN ===
Sin errores.
```

Si hay fallos, en lugar de `Sin errores.` aparecen líneas `Línea N: Error: …`. El bloque `=== ADVERTENCIAS ===` (`Línea N: Warning: …`) sale solo si hay avisos. Después, siempre:

```text
=== REPRESENTACIÓN INTERMEDIA (TERCETOS) ===
=== TABLA DE SÍMBOLOS ===
```

`ejecutar_test.bat` muestra ese listing. Si llega a `.exe`:

```text
=== SALIDA DE EJECUCIÓN ===
…salida del programa…
=== FIN DE EJECUCIÓN (código N) ===
```

Si la compilación tiene errores, no hay `.asm` y corta con `No se genero …asm: la compilacion tiene errores.` MASM o el link: `ENSAMBLADO FALLIDO` / `ENLACE FALLIDO`. `COMPILACION FALLIDA` solo si `compilador.exe` no arranca. El código N es el del `.exe` (0 normal; 1 overflow de suma; 2 overflow float; 3 resta negativa; 4 enum inválido).

```bat
set MASM_DIR=D:\masm32
.\ejecutar_test.bat test\tp2\generales\aritmetica.txt
.\test_todos.bat
.\test_individual.bat test\tp2\generales\aritmetica.txt
```

En PowerShell, para cambiar `MASM_DIR` en la sesión actual:

```powershell
$env:MASM_DIR = "D:\masm32"
.\ejecutar_test.bat test\tp2\generales\aritmetica.txt
```

En Linux/Git Bash, los mismos nombres con extensión `.sh`:

```bash
MASM_DIR=/c/masm32 ./ejecutar_test.sh test/tp2/generales/aritmetica.txt
MASM_DIR=/c/masm32 ./test_todos.sh
MASM_DIR=/c/masm32 ./test_individual.sh test/tp2/generales/aritmetica.txt
```

#### `test_individual.bat`

Un solo `.txt`. Borra `.obj` y `.exe` previos (no el `.asm`), oculta la salida del compilador y de MASM, e informa `OK` o `SKIP` por etapa. No ejecuta el `.exe`:

```bat
.\test_individual.bat test\tp2\generales\aritmetica.txt
```

#### `test_todos.bat`

Todos los `.txt` bajo `test/`. Misma limpieza y mismas etapas. `ASM SKIP` es esperable en casos inválidos. El script no falla el proceso por esos skips y no ejecuta los `.exe`:

```bat
.\test_todos.bat
```

Una lista de rutas que llegan a `.exe` (compilador sin errores, MASM y link), agrupadas por carpeta, está en `tests_con_exe.md`.

---

## Requisitos para correrlo

Ver la sección [Cómo compilar un fuente hasta `.exe`](#cómo-compilar-un-fuente-hasta-exe-windows--masm32). El paquete incluye `compilador.exe`, `compilador.jar` y el JRE en `jre/`. **No hace falta un JDK ni compilar los fuentes Java.**

## Cómo correrlo

Desde la carpeta que contiene `compilador.exe`:

```bat
compilador.exe test\tp2\generales\aritmetica.txt
```

El argumento es la ruta del archivo fuente. Si no se pasa ninguno, el programa busca `input.txt` en la carpeta actual. Eso alcanza para ver la consola y, si no hay errores, el `.asm`. Para listing detallado, `.obj`, `.exe` y ejecutar el programa si se genera, usar `ejecutar_test.bat`. Los Pasos 2 a 4 cubren el pipeline a mano.

### Catálogo de `test/`

Cada caso es un `.txt` del lenguaje. Cualquiera se puede pasar a `compilador.exe` o a `ejecutar_test.bat`. Los inválidos se prueban en la consola (errores) y **no** deben generar `.asm`. Los válidos siguen hasta `.exe` si MASM y el link aceptan el `.asm`.

- `test/tp1/` — léxico: constantes `ulongint` y `doublef` (rango y formato), identificadores, palabras reservadas, cadenas y comentarios; válidos e inválidos. Casi todos cortan en el compilador.
- `test/tp2/` — sintaxis y reglas del grupo. `generales/` mezcla programas válidos (`aritmetica.txt`, `00_programa_valido.txt`, …) con errores previstos (falta de nombre, `begin`, `end`, `;`, paréntesis, etc.). El resto: `verificacion_r17_asig_expresiones/`, `verificacion_r19_param_reales/`, `verificacion_r23_enums/`, `verificacion_r33_conversion/`.
- `test/semantica/` — semántica y codegen de `if`/`repeat`, asignaciones y clases: `estructuras/`, `asignaciones/`, `atributos_herencia/` (incluye funciones anidadas: `08_prueba_funcion_anidada.txt`).
- `test/test_tp_4/` — casos de generación (TP4): `Control_flujo_comparadores/`, `Funciones_y_metodos/` (llamadas y funciones anidadas invocadas: `13_funciones_anidadas_invocadas.txt`), `Objetos_atributos/`, `Salida_consola/`, `Integracion/`, `herencia_circular/`. Detalle de reglas en `test/test_tp_4/guia.md`.
- `test/e2e/` — programas más largos que combinan varios temas (comentarios, `doublef`, herencia, aritmética).
- `test/chequeos_ejecucion/` — el `.exe` **sí** se genera; el fallo es en runtime (overflow de suma, producto `doublef`, resta negativa, enum inválido). El código de salida distinto de 0 es el resultado esperado.

Ejemplos:

```bat
compilador.exe test\tp1\verificacion_constantes_ulongint\05_limites_validos.txt
compilador.exe test\semantica\estructuras\01_repeat_simple.txt
```

```bat
.\ejecutar_test.bat test\test_tp_4\Funciones_y_metodos\13_funciones_anidadas_invocadas.txt
```
