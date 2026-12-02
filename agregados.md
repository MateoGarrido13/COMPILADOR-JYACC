# Archivos generados en esta sesión por tema del grupo 43

Este documento resume los tests creados, renombrados y modificados durante esta sesión de trabajo, organizados por tema del grupo 43.

---

## Tema 6 — Enteros `ulongint`

### Carpeta: `test/tp1/verificacion_constantes_ulongint/`

**Renombrados (numerados desde 01):**
- `01_limites_validos.txt` — antes `limites_validos.txt`
- `02_fuera_de_rango.txt` — antes `fuera_de_rango.txt`
- `03_caracter_invalido_suelto.txt` — antes `caracter_invalido_suelto.txt`

**Creados:**
- `04_redeclaracion_ulongint_mismo_ambito.txt` — intenta declarar dos variables `ulongint` con el mismo identificador en el mismo ámbito; espera error semántico de redeclaración.
- `05_declaracion_500_variables_ulongint.txt` — declara 500 variables `ulongint` (`v0001` a `v0500`) en el mismo ámbito; espera compilación sin errores de redeclaración.

**Modificados (comentario de comportamiento esperado agregado al inicio):**
- `01_limites_validos.txt`
- `02_fuera_de_rango.txt`
- `03_caracter_invalido_suelto.txt`

---

## Tema 8 — Reales `doublef`

### Carpeta: `test/tp1/verificacion_constantes_doublef/`

**Renombrados (numerados desde 01):**
- `01_chequeo_formatos.txt` — antes `chequeo_formatos.txt`
- `02_fuera_de_rango.txt` — antes `fuera_de_rango.txt`
- `03_limites_validos.txt` — antes `limites_validos.txt`

**Creados:**
- `04_calculos_combinados_doublef.txt` — cálculos combinados con `+`, `-`, `*`, `/` y paréntesis sobre variables `doublef`.
- `05_declaracion_500_variables_doublef.txt` — declara 500 variables `doublef` (`v0001` a `v0500`) en el mismo ámbito.
- `06_operador_unario_doublef.txt` — operador unario menos sobre variable `doublef` y doble negación `-(-d)`.

### Carpeta: `test/tp2/generales/`

**Creados:**
- `30_operaciones_aritmeticas_ulongint.txt` — cuatro operaciones aritméticas (`+`, `-`, `*`, `/`) sobre `ulongint`.
- `31_operador_unario_ulongint.txt` — operador unario menos sobre constante `ulongint` (`-(-$1ul)`).
- `32_error_operador_asignacion_y_unario_ulongint.txt` — operador inválido `;=` y unario menos sobre variable `ulongint`.

### Carpeta: `test/chequeos_ejecucion/i_doublef_underflow_repeat_while/`

**Creados:**
- `01_doublef_underflow_repeat_while.txt` — `repeat`/`while` con `doublef` en underflow y `pout` por iteración; condición con `ulongint` incrementando (mínimo 50 iteraciones).

### Carpeta: `test/semantica/asignaciones/`

**Creados:**
- `26_asignacion_ulongint_a_doublef.txt` — intenta asignar `ulongint` a `doublef` directamente y en expresión combinada; espera error de tipos incompatibles.
- `27_division_sucesiva_doublef.txt` — división sucesiva por 2 de una variable `doublef` con `pout` después de cada división, repetido 100 veces.

---

## Tema 9 — Cadenas de una línea

### Carpeta: `test/tp1/verificaciones_comentarios_cadenas/`

**Renombrados (numerados desde 01):**
- `01_cadena_con_guion_bajo.txt` — antes `cadena_con_guion_bajo.txt`
- `02_cadenas_invalidas.txt` — antes `cadenas_invalidas.txt`
- `03_cadenas_validas.txt` — antes `cadenas_validas.txt`
- `04_comentarios_invalidos.txt` — antes `comentarios_invalidos.txt`
- `05_comentarios_validos.txt` — antes `comentarios_validos.txt`
- `06_guion_bajo_en_comentario_y_cadena.txt` — antes `guion_bajo_en_comentario_y_cadena.txt`

**Creados:**
- `07_cadena_vacia.txt` — cadena vacía `{}`.
- `08_cadena_caracteres_especiales.txt` — cadena con símbolos `= + - * / ; : , .` y dígitos dentro de llaves.
- `09_cadena_barra_n.txt` — cadena que contiene literalmente los caracteres `\n` (barra-n).
- `10_comentarios_alineados.txt` — comentarios multilínea alineados uno al lado del otro.
- `11_cadena_con_comentario_dentro.txt` — cadena que contiene literalmente `{{` y `}}` dentro de llaves simples `{}`.
- `12_comentario_con_cadena_dentro.txt` — comentario multilínea que contiene llaves simples `{}` dentro.
- `13_cadena_con_llaves_sueltas.txt` — cadena con llaves sueltas `{` y `}` dentro de llaves externas.
- `14_llave_suelta_y_cadena.txt` — llave suelta `{` seguida de una cadena válida `{ok}`.

---

## Tema 16 — Comentarios multilínea `{{ ... }}`

Cubiertos en la misma carpeta `test/tp1/verificaciones_comentarios_cadenas/`:
- `04_comentarios_invalidos.txt` — comentario sin cierre `}}`.
- `05_comentarios_validos.txt` — comentario multilínea válido de varias líneas con comentario embebido.
- `06_guion_bajo_en_comentario_y_cadena.txt` — comentario con guion bajo interno.
- `10_comentarios_alineados.txt` — comentarios multilínea alineados.
- `12_comentario_con_cadena_dentro.txt` — comentario con llaves simples internas.

---

## Tema 13 — Sentencia `repeat`/`while`

### Carpeta: `test/semantica/estructuras/`

**Creados:**
- `30_repeat_condicion_falsa_inicio.txt` — condición falsa desde el inicio; el cuerpo se ejecuta exactamente una vez (prueba al final).
- `31_repeat_contador_cuerpo.txt` — variable de control modificada dentro del cuerpo (`n := n + 1$ul`), condición `while (n <= 5$ul)`.
- `32_repeat_condicion_mayor_igual.txt` — comparador `>=` en la condición del `while`.
- `33_repeat_condicion_variable_no_declarada.txt` — variable no declarada (`y`) en la condición; espera error semántico de identificador no declarado.
- `34_repeat_condicion_cadena.txt` — condición de tipo cadena en el `while`; espera rechazo semántico.
- `35_repeat_cuerpo_vacio.txt` — `repeat` sin cuerpo entre `repeat` y `while`; espera error sintáctico.
- `36_repeat_anidado_tres_niveles.txt` — tres niveles de anidamiento de `repeat`/`while`.

---

## Tema 19 — Orden de evaluación de los parámetros

### Carpeta: `test/tp2/verificacion_r19_param_reales/`

**Creados:**
- `10_funcion_50_parametros.txt` — función con 50 parámetros `ulongint`, invocada con orden de evaluación `[50,49,...,1]` para verificar que el analizador acepte la cantidad de parámetros y el orden correspondiente.
- `11_orden_posiciones_enteros_y_reales.txt` — función con 3 parámetros, invocada con orden `[1,2,3]` (enteros, válido) y con orden `[1.0,2.0,3.0]` (reales; se espera que el analizador rechace posiciones no enteras).
- `12_parametro_real_suma_variables.txt` — función con 2 parámetros, invocada pasando como primer argumento real la suma de dos variables (`a + b`) con orden `[2,1]`.

---

## Tema 23 — Enumeraciones

### Carpeta: `test/tp2/verificacion_r23_enums/`

**Creados:**
- `06_enum_100_valores.txt` — enumeración con 100 valores posibles (`valores100 = [1$ul, 2$ul, ..., 100$ul]`), con 3 variables de ese tipo asignadas a valores dentro del rango.

---

## Tema 25 — Clases / asignación estructural

### Carpeta: `test/test_tp_4/Objetos_atributos/`

**Creados:**
- `05_copia_estructural_compatible_4_atributos.txt` — copia estructural válida entre clases con 4 atributos cada una. Clase `c` con 2 atributos, clase `b` hereda de `c` y agrega 2 propios (total 4: c1, c2, b3, b4). Clase `a` (sin herencia) con 4 atributos (a1, a2, a3, a4). Como ambas tienen la misma cantidad y orden de tipos (4 ulongint), `objB := objA` es válida por compatibilidad estructural (COPY).
- `06_copia_estructural_incompatible_herencia_compartida.txt` — copia estructural inválida entre clases que heredan de la misma base pero con distinta cantidad de atributos. Clase `a` con 1 atributo, clase `b` hereda de `a` y agrega 2 (total 3), clase `c` hereda de `a` y agrega 1 (total 2). Como b y c no tienen la misma cantidad de atributos (3 vs 2), `objC := objB` es inválida por regla D4.
- `07_copia_estructural_incompatible_orden_tipos.txt` — copia estructural inválida por diferencia de tipos y orden. Clase `a` con 3 atributos ulongint (var_1, var_2, var_3); clase `b` con mismos nombres pero var_2 es doublef (invalido por tipo). Clase `c` hereda de `a` y agrega var_4 doublef (total 4: ul,ul,ul,df); clase `d` hereda de `b` y agrega var_4 ulongint (total 4: ul,df,ul,ul). Aunque c y d tienen la misma cantidad y los mismos tipos en conjunto, el orden difiere, por lo que `objD := objC` es inválida por regla D4.

---

## Tema 28 — Acceso a atributos con punto

### Carpeta: `test/semantica/atributos_herencia/`

**Creados:**
- `13_atributo_inexistente.txt` — acceso a atributo que no pertenece a la clase. Se declara `class punto` con `ulongint x; ulongint y;` y se intenta `p1.z := 30$ul;` donde `z` no es un atributo de `punto`. Se espera error semántico de atributo no declarado.
- `14_atributo_de_atributo_clase.txt` — acceso encadenado a atributo de atributo de clase. La clase `a` tiene un atributo de tipo clase `b`, y `b` tiene un atributo `x` de tipo `ulongint`. Se verifica el acceso `objA.atributo_b.x := 42$ul;` y `pout(objA.atributo_b.x);`.
- `15_asignacion_encadenada_atributos.txt` — asignación encadenada de atributos. Se declara `class punto` con `ulongint x;` y dos objetos `p1, p2`. Se ejecuta `p1.x := p2.x := 10$ul;` y se verifica que ambos atributos queden con el valor 10 mediante `pout`.
- `16_operacion_aritmetica_atributos.txt` — operación aritmética entre atributos de objetos. Se declara `class punto` con `ulongint x;` y dos objetos `p1, p2`. Se asigna `p1.x := 10$ul;`, `p2.x := 20$ul;` y se ejecuta `pout(p1.x + p2.x);` para verificar que el resultado sea 30.
- `17_atributo_parametro_funcion.txt` — atributo de clase pasado por parámetro a una función. Se declara `class punto` con `ulongint x;` y un objeto `p1`. Se imprime `p1.x` antes de llamar a la función, se pasa `p1.x` como parámetro real a `incrementar_cero` (que hace `v := v + 0$ul` y retorna `v`), y se imprime `p1.x` dentro y afuera de la función para verificar que el valor se mantiene (42).

---

## Tema 31 — Herencia múltiple con prefijo

### Carpeta: `test/semantica/atributos_herencia/`

**Creados:**
- `18_clase_base_no_declarada.txt` — herencia de clase base no declarada. Se declara `class hija` que intenta heredar de `clase_inexistente`, la cual no tiene definicion previa en el programa. Se espera que el analizador semantico reporte error de clase base no declarada antes de iniciar el programa.
- `19_herencia_atributo_x_niveles.txt` — herencia multinivel con atributo x en cada nivel (a → b → c). Cada clase define su propio `ulongint x`. Funcion `incrementar_x` incrementa el valor en 1 y se imprime cada nivel (a.x, b.x, c.x) antes y despues. Instancia de c que hereda de todos.
- `20_metodo_sobrescrito.txt` — metodo sobrescrito en clase hija. Clase `padre` define metodo `m` que retorna 1, clase `hija` hereda de padre y redefine metodo `m` que retorna 2. Se invocan ambos con prefijo (`obj.padre.m()` y `obj.hija.m()`) para verificar que cada uno ejecute su propia implementacion.

---

## Tema 33 — Conversión explícita `todf`

### Carpeta: `test/tp2/verificacion_r33_conversion/`

**Creados:**
- `06_todf_limite_magnitud_ulongint.txt` — conversion `todf` en el limite de magnitud de `ulongint`. Se declara `ulongint x;` y `doublef z;`, se asigna `x := 4294967295$ul;` (valor maximo de ulongint, sin signo, cabe en doublef) y `z := todf(x);`. Se espera que el analizador acepte la conversion y que `pout(z);` imprima el resultado correctamente como `doublef`. No se admiten valores negativos porque `ulongint` es sin signo.
- `07_todf_variable_ya_doublef.txt` — conversion `todf` en casos no validos. Se declara `ulongint x;` y `doublef z;`. Se hace `z := todf(x)` (valido), luego `z := todf(z)` (no tiene sentido: origen ya es doublef), `todf(todf(x))` (doble conversion invalida: el resultado de todf ya es doublef) y `z := todf(x + 1.5)` (conversion de operacion aritmetica entre entero y doublef, la operacion ya es doublef por el operando doublef). Se espera que el analizador semantico reporte error en las conversionnes que no tienen sentido o son invalidas.

---

## Resumen general

| Tema | Descripción | Archivos creados | Archivos renombrados | Archivos modificados | Generados en este chat |
|------|-------------|------------------|----------------------|----------------------|------------------------|
| 6 | Enteros `ulongint` | 2 | 3 | 3 | Sí |
| 8 | Reales `doublef` | 6 | 3 | 0 | Sí |
| 9 | Cadenas de una línea | 8 | 6 | 0 | Sí |
| 13 | Sentencia `repeat`/`while` | 7 | 0 | 0 | Sí |
| 16 | Comentarios multilínea | 2 (compartidos con 9) | 0 | 0 | Sí |
| 19 | Orden de evaluación de los parámetros | 3 | 0 | 0 | Sí |
| 23 | Enumeraciones | 1 | 0 | 0 | Sí |
| 25 | Clases / asignación estructural | 3 | 0 | 0 | Sí |
| 28 | Acceso a atributos con punto | 5 | 0 | 0 | Sí |
| 31 | Herencia múltiple con prefijo | 3 | 0 | 0 | Sí |
| 33 | Conversión explícita `todf` | 2 | 0 | 0 | Sí |

**Nota:** Las carpetas `test/semantica/estructuras/` y `test/tp2/generales/` empiezan en numeración `00` y fueron dejadas tal cual, según indicación previa.

---

## Temas del grupo 43 sin casos generados

Todos los temas del grupo 43 tienen al menos un caso de prueba generado en `test/`. No hay temas del grupo 43 sin cobertura:

| Tema | Descripción | Casos en `test/` | Generados en este chat |
|------|-------------|------------------|------------------------|
| 6 | Enteros `ulongint` | Sí | Sí |
| 8 | Reales `doublef` | Sí | Sí |
| 9 | Cadenas de una línea | Sí | Sí |
| 13 | Sentencia `repeat`/`while` | Sí | Sí |
| 16 | Comentarios multilínea | Sí | Sí |
| 17 | Asignación en expresiones | Sí | Sí |
| 19 | Orden de evaluación de los parámetros | Sí | Sí |
| 23 | Enumeraciones | Sí | Sí |
| 25 | Clases / asignación estructural | Sí | Sí |
| 28 | Acceso a atributos con punto | Sí | Sí |
| 31 | Herencia múltiple con prefijo | Sí | Sí |
| 33 | Conversión explícita `todf` | Sí | Sí |

**Conclusión:** No hay temas del grupo 43 pendientes de generar casos. Todos cuentan con pruebas asociadas, y todos los archivos listados en "Archivos creados" fueron generados en esta sesión de chat.

---

*Generado durante esta sesión de trabajo. Los archivos están bajo el directorio raíz del repositorio y sus respectivas subcarpetas en `test/`.*
