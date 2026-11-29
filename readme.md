# Compilador - Grupo 43

Compilador desarrollado para la materia Compiladores e Intérpretes, de la carrera Ingeniería en Sistemas de la Facultad de Ciencias Exactas de la UNICEN.

El programa lee un archivo fuente del lenguaje definido en los trabajos prácticos de la cursada 2026 y encadena el analizador léxico del TP1 con el analizador sintáctico del TP2. El léxico reconoce los tokens con una matriz de transiciones. El sintáctico es un parser LALR(1) generado con BYACC/J a partir de la gramática del grupo. La salida por consola está momentáneamente en el formato TP3 (fuente numerado, tokens, estructuras, errores, tabla de símbolos y tercetos): un cambio temporal implementado para 6.0 fue revertido por pedido del usuario, que eliminará ese bloque manualmente antes de entregar. El `.asm` se escribe solo cuando la compilación no tiene errores. Detalles en `docs/TP4/DECISIONES_6.0.md`.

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

---

### Convención de nombres (plan vs reglas del grupo)

En la documentación conviven dos numeraciones a propósito:

| Tipo | Ejemplos | Significado |
|------|----------|-------------|
| **Tema / regla del grupo** | 6, 8, 13, **17**, **19**, **23**, **25**, **28**, **31**, **33** | Ítems de la consigna del compilador del grupo. Aparecen en commits, carpetas `test/tp2/verificacion_rNN_*` y en archivos `docs/PROMPT-NN.md` cuando el número es el del tema. |
| **Paso del plan de prompts** | 0, 1A, 1B, 2, 2B, **3.1** … **3.10** | Orden de trabajo definido en `docs/Promt.md` y resumido en `docs/PROMPT-PLAN.md`. Los `docs/PROMPT-*.md` de la base (0, 1A, 2, 6-8, …) siguen el plan; la iteración **3.x** no coincide siempre con el dígito del nombre del archivo. |
| **Decisión de diseño** | `docs/PROMPT-3.10.md` | Excepción: archivo con forma **3.10** pero contenido de la decisión **D3** (prefijo en herencia), no el registro de implementación. La implementación del tema 31 está en `docs/PROMPT-31.md`. |

Correspondencia entre iteración **3.x** del plan y tema del grupo:

| Plan (`Promt.md`) | Tema(s) grupo | Documento principal |
|-------------------|---------------|---------------------|
| 3.1 | 6 y 8 | `docs/PROMPT-6-8.md` |
| 3.2 | 9 y 16 | `docs/PROMPT-9-16.md` |
| 3.3 | 13 | `docs/PROMPT-13.md` |
| 3.4 | 17 | `docs/PROMPT-17.md` |
| 3.5 | 33 | `docs/PROMPT-33.md` |
| 3.6 | 19 | `docs/PROMPT-19.md` |
| 3.7 | 23 | `docs/PROMPT-23.md` |
| 3.8 | 25 | `docs/PROMPT-25.md` |
| 3.9 | 28 | `docs/PROMPT-28.md` |
| 3.10 | 31 | `docs/PROMPT-31.md` (+ decisión D3 en `docs/PROMPT-3.10.md`) |

---

## Estado actual del proyecto

| Campo | Valor |
|-------|-------|
| Rama | `tp4alt` |
| Último commit en `HEAD` | `7e468d2 — 5f: Restas ulongint, pruebas y documentacion` |
| Último commit de código del plan | TP3: `71cdbcd 3.10: Herencia múltiple con documentacion alineada` (rama `SEMANTICAStp03`); TP4: `7e468d2 5f: Restas ulongint, pruebas y documentacion` (rama `tp4alt`) |
| Prompts ejecutados | TP3: 0, 1A, 1B, 2, 2B, 6 y 8, 9 y 16, 13, 17, 33, 19, 23, 25, 28, 31 (completado en rama `SEMANTICAStp03`); TP4: Prompt 1, 2, 3, 4 y 5 completados (rama `tp4alt`) |
| Prompt en curso / siguiente | Prompt 6 de TP4 — Integración final, contrato de salida TP4 y suite de pruebas |
| Commits del plan completados | TP3: 15 de 15; TP4: 5 de 6 |

### Reglas de granularidad para commits

Cada commit del plan debe cumplir, salvo excepciones justificadas:

- **Máximo 200 líneas modificadas** por commit (suma de inserciones y borrados).
- **Máximo 10 archivos modificados** por commit.
- Cada commit debe ser reviewable de forma independiente (tests y docs junto al código).

Cuando un prompt supere esos límites, se divide en commits más pequeños manteniendo el orden del plan.

---

## Plan de prompts — progreso

| # | Prompt | Estado | Archivo de decisiones | Tests |
|---|--------|--------|----------------------|-------|
| 0 | Baseline reproducible | ✅ Ejecutado | `docs/PROMPT-0.md` | 65 casos de regresión |
| 1A | Base de Name Mangling | ✅ Ejecutado | `docs/PROMPT-1A.md` | `prompt-1a-ambitos/` |
| 1B | Apertura y cierre real de ámbitos | ✅ Ejecutado | `docs/PROMPT-1B.md` | `prompt-1b-name-mangling/` |
| 2 | Igualdad estricta de tipos | ✅ Ejecutado | `docs/PROMPT-2.md` | `prompt-2-tipos-estrictos/` |
| 2B | Codegen base (tercetos, `pout`, `ret`, `todf`, `PAR`/`CALL`/`CALLMET`) | ✅ Ejecutado | `docs/PROMPT-2B.md` | `prompt-2b-codegen-base/` |
| **6 y 8** | **Constantes `ulongint` y `doublef` — tipado en el léxico** | ✅ Ejecutado | `docs/PROMPT-6-8.md` | `test/tp1/verificacion_constantes_*` + `prompt-3-1-constantes/` |
| 9 y 16 | Cadenas y comentarios | ✅ **Ejecutado (validado por lexico)** | `docs/PROMPT-9-16.md` | `test/tp1/verificaciones_comentarios_cadenas/` + `test/TP3_y_TP4/CADENAS_COMENTARIOS/` |
| 13 | `repeat while` — condiciones booleanas y tipo | ✅ **Ejecutado y revisado** | `docs/PROMPT-13.md` | `test/TP3_y_TP4/ITERACION/` |
| **17** | **Asignación dentro de expresiones** | ✅ **Ejecutado y revisado** | `docs/PROMPT-17.md` | `test/tp2/verificacion_r17_asig_expresiones/` |
| 33 | Conversión `todf` — restricción de origen | ✅ **Ejecutado** | `docs/PROMPT-33.md` | `test/tp2/verificacion_r33_conversion/` |
| 19 | Parámetros reales y orden | ✅ **Ejecutado** | `docs/PROMPT-19.md` | `test/tp2/verificacion_r19_param_reales/` |
| 23 | Enumeraciones | ✅ **Ejecutado** | `docs/PROMPT-23.md` | `test/tp2/verificacion_r23_enums/` |
| 25 | Objetos y asignación estructural | ✅ **Ejecutado** | `docs/PROMPT-25.md` | `test/tp2/verificacion_r25_objetos/` |
| 28 | Acceso tradicional a atributos | ✅ **Ejecutado** | `docs/PROMPT-28.md` | `test/tp2/verificacion_r28_r31_atributos/` |
| 31 | Herencia múltiple con prefijo (D3 revisada) | ✅ **Ejecutado** | `docs/PROMPT-31.md` | `test/tp2/verificacion_r28_r31_atributos/` |

### Plan

El plan de prompts de TP3 quedó completo con el 31 (rama `SEMANTICAStp03`). El proyecto continúa en la rama `tp4alt` con el plan de TP4 (ver `docs/TP4/PlanTP4.md`).

## TP4 — Plan de prompts (rama `tp4`)

| # | Prompt | Estado | Archivo de decisiones | Tests |
|---|--------|--------|----------------------|-------|
| 1 | Auditoría fina y adaptación de TS/Tercetos para ASM | ✅ **Ejecutado** | `docs/TP4/PROMPT-1.md`, `docs/TP4/IR_CONTRATO.md`, `docs/TP4/DECISIONES_P1.md` | `test/tp2/generales/00_programa_valido.txt`, `test/TP3_y_TP4/ITERACION/01_repeat_simple.txt`, `test/tp2/verificacion_r17_asig_expresiones/estructura_respetada.txt`, `test/tp2/verificacion_r33_conversion/todf_a_entero.txt`, `test/tp2/verificacion_r25_objetos/misma_estructura.txt`, `test/tp2/verificacion_r28_r31_atributos/metodo_heredado_prefijado_con_orden.txt` |
| 2 | Esqueleto GeneradorAssembler y sección `.DATA` | ✅ **Ejecutado** | `docs/TP4/DECISIONES_P2.md` | `test/tp2/generales/00_programa_valido.txt` (genera `.asm` esqueleto) |
| 3 | Traducción básica a `.CODE`: aritmética, asignación y `todf` | ✅ **Ejecutado** | `docs/TP4/DECISIONES_P3.md` | Caso con `ulongint`, `doublef`, `+`, `*`, `todf` y asignaciones |
| 4 | Control de flujo y temas particulares (13,19,25,28,31) en ASM | ✅ **Ejecutado** | `docs/TP4/DECISIONES_P4.md`, `docs/TP4/TEMPLATES_ASM.md` | `test_tp_4/Integracion/` + regresiones 4d, 4c, 4b, 4a, 3, 2 |
| 5 | Errores en tiempo de ejecución Grupo 43 (b, e, f, h) | 5.0, 5.b, 5.e, 5.f, 5.h ✅ Ejecutado | `docs/TP4/DECISIONES_5.0.md`, `DECISIONES_5.b.md`, `DECISIONES_5.e.md`, `DECISIONES_5.f.md`; 5.h implementado en `GeneradorAssembler.java` | `test_tp_4/resta_enteros_negativos/`, `producto_doublef/`, `resta_enteros_negativa/`, `test_tp_4/enumerados/` |
| 6 | Integración final, contrato de salida TP4 y suite de pruebas | ⏳ Pendiente | — | — |

## Prompt 25 — ejecutado

La regla D4 (misma cantidad de atributos y mismo orden de tipos) y la forma de copia `(COPY, destino, origen)` están en `docs/PROMPT-25.md`. Los métodos agregados están en `docs/DEC-9.md`. Los casos están en `test/tp2/verificacion_r25_objetos/`. `docs/DEC-6.md` no se tocó: sigue siendo el registro de constantes.

## Prompt 28 — ejecutado

`objeto.atributo` solo ve atributos propios de la clase del objeto. La asignación emite `(:=, objeto.atributo, valor)` y el tipo del atributo entra en operadores y en `pout`. Al declarar el objeto se materializan sus atributos en la Tabla de Símbolos como `objeto.atributo:ambito`, con tipo y uso `atributo`; cada objeto tiene entradas independientes. El detalle está en `docs/PROMPT-28.md` y `docs/DEC-10.md`. Los casos están en `test/tp2/verificacion_r28_r31_atributos/`.

## Prompt 31 — ejecutado

El miembro heredado exige `objeto.clase.miembro`. La base se valida antes de entrar en `heredaDe`, y la llamada aceptada emite `(PAR, formal, real)` y `(CALLMET, objeto, metodo)`. Los atributos heredados también se materializan por objeto con el prefijo de la clase que los declara (`a1.padre.y:main`). El detalle está en `docs/PROMPT-31.md` y `docs/DEC-10.md`.

---

## Issues abiertas

Las siguientes issues se desprenden del plan de prompts y de `docs/SEMANTICAS_FALTANTES.md`:

| Issue | Prompt | Descripción | Prioridad |
|-------|--------|-------------|-----------|
| Tipado de constantes en el léxico | 6 y 8 | `AccionConstanteEntera` y `AccionConstanteFloat` ahora insertan las constantes con `tipoDato` (`ulongint` o `doublef`) y `uso = CONSTANTE` durante el análisis léxico, usando `insertarConstante`. Resuelto. | Alta (completado) |
| Validación de cadenas y comentarios | 9 y 16 | `AccionCadena.java` ya inserta cadenas con tipo `cadena`, no permite saltos de línea y descarta comentarios `{{...}}`. Validado por el lexico. | Media (completado) |
| Condiciones booleanas en `repeat while` | 13 | Condicion con chequeo de mismo tipo y rechazo de cadena en `AccionesDeclaraciones.java`. Cuerpo de repeat con todas las sentencias ejecutables. Los casos válidos de ITERACION pasan y el 11 informa el error de tipos esperado. Revisado en `docs/REVISION-3-3-3-4.md`. | Media (completado) |
| Asignación interna en expresiones | 17 | `AsignacionEnExpresion` se crea en `AccionesExpresiones.java`, el generador emite `(:=, destino, derecho)` en `emitir()`, y se detecta el anidamiento (sin contar asignaciones en parámetros reales, Tema 19). Anidamiento, destino no asignable y tipos incompatibles ya no emiten tercetos. Revisado en `docs/REVISION-3-3-3-4.md`. | Media (completado) |
| Restricción de origen en `todf` | 33 | `CONVERSION_TODF` valida el tipo del operando: acepta `ulongint` o enum con base `ulongint`, y reporta `todf solo convierte enteros a doublef` para `doublef` o cualquier otro origen. El codegen `(todf, valor, --)` y el tipo `doublef` ya venían del Prompt 2B. Documentado en `docs/PROMPT-33.md`. | Media (completado) |
| Tipos de parámetros reales | 19 | Resuelto: se verifican cantidad, orden, formal y tipos de argumentos; se propaga el tipo de retorno. Ver `docs/PROMPT-19.md`. | Completado |
| Enumeraciones | 23 | Resuelto: valida declaración, ámbito, base homogénea, tipos de variables y pertenencia de constantes. Ver `docs/PROMPT-23.md`. | Completado |
| Asignación estructural de objetos | 25 | Resuelto: D4 exige la misma cantidad de atributos y el mismo orden de tipos; la asignación entre objetos emite `(COPY, destino, origen)`. Ver `docs/PROMPT-25.md`. | Completado |
| Acceso a atributos con punto | 28 | Resuelto: el receptor tiene que ser de tipo clase y el atributo, propio. La asignación emite `(:=, objeto.atributo, valor)` y cada objeto tiene entradas de atributo propias en la TS. Ver `docs/PROMPT-28.md` y `docs/DEC-10.md`. | Completado |
| Herencia múltiple con prefijo | 31 | Resuelto: la base se valida, el miembro heredado exige prefijo y la llamada aceptada emite `CALLMET`. Ver `docs/PROMPT-31.md`. | Completado |

---

### Nota: cadenas y comentarios (Prompt 9 y 16)

**Validado por el léxico.** Según `docs/SEMANTICAS_FALTANTES.md` y `docs/Promt.md` (Prompt 3.2), las cadenas de una línea se insertan con tipo `cadena`, no se permiten saltos de línea, y los comentarios multilínea `{{ ... }}` se descartan por completo. No se detectó un faltante léxico importante; hay casos TP1 para estos temas en `test/tp1/`.

> **RIESGO:** futuras modificaciones sobre el core del compilador (léxico, tabla de símbolos o acciones semánticas) llevarán a una revisión de estas reglas antes de la entrega final.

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

---

## Documentos de decisión

Cada prompt ejecutado deja su archivo de decisiones en `docs/`:

- `docs/PROMPT-PLAN.md` — plan reajustado de prompts con decisiones D1 a D5
- `docs/PROMPT-0.md` — baseline reproducible
- `docs/PROMPT-1A.md` — base de Name Mangling
- `docs/PROMPT-1B.md` — apertura y cierre real de ámbitos
- `docs/PROMPT-2.md` — igualdad estricta de tipos
- `docs/PROMPT-2B.md` — codegen base
- `docs/PROMPT-3.10.md` — herencia múltiple con prefijo (D3 revisada)
- `docs/SEMANTICAS_FALTANTES.md` — diagnóstico de faltantes por tema
 - `docs/PROMPT-6-8.md` — tipado de constantes ulongint y doublef en el lexico
 - `docs/PROMPT-9-16.md` — cadenas y comentarios validados por el lexico
 - `docs/PROMPT-13.md` — condicion booleana y tipo en repeat while
 - `docs/PROMPT-17.md` — asignación dentro de expresiones
 - `docs/PROMPT-19.md` — parámetros reales y orden
 - `docs/PROMPT-23.md` — enumeraciones
 - `docs/PROMPT-33.md` — conversión `todf`
- `docs/PROMPT-28.md` — acceso tradicional a atributos
- `docs/PROMPT-31.md` — herencia múltiple con prefijo
 - `docs/DEC-6.md` — registro de tipos de constantes en el analisis lexico
 - `docs/DEC-7.md` — cadenas y comentarios (prompt 3.2)
 - `docs/DEC-8.md` — condicion booleana y tipo en repeat while (prompt 3.3)
 - `docs/DEC-9.md` — metodos de la asignacion estructural de objetos (prompt 3.8)
 - `docs/DEC-10.md` — entradas de atributos por objeto en la tabla de simbolos
 - `docs/DEC-11.md` — herencia invalida sin espera de la clase base
 - `docs/REVISION-3-1-3-2.md` — revisión y correcciones de las iteraciones 3.1 y 3.2 (contenido en la sección "Revisión de las iteraciones 3.1 y 3.2" de `docs/PROMPT-6-8.md`)
 - `docs/REVISION-3-3-3-4.md` — revisión y correcciones de las iteraciones 3.3 y 3.4

### TP4 (rama `tp4`)

- `docs/TP4/PROMPT-1.md` — auditoría fina y adaptación de TS/Tercetos para ASM
- `docs/TP4/IR_CONTRATO.md` — contrato IR (tercetos, operandos, operadores, representaciones)
- `docs/TP4/DECISIONES_P1.md` — decisiones y cambios del Prompt 1 TP4
- `docs/TP4/PlanTP4.md` — plan incremental de prompts TP4
