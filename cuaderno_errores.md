# Cuaderno de errores

Cada pregunta o ejercicio que falle, con su tema y la razón.
En la semana 8 el repaso se hace solo con este archivo.

## Cómo llenarlo
- **Fuente:** ejercicios del día, quiz, espiral, simulacro.
- **Tema:** usar el nombre de la semana (ej. `S1 · DISTINCT`, `S3 · OUTER JOIN`).
- **Por qué fallé:** una de estas causas, más una nota corta:
  - `Concepto`: no sabía o entendí mal la regla.
  - `Lectura`: leí mal la pregunta o una opción.
  - `Trampa`: caí en una trampa típica (NULL, precedencia, sintaxis 23ai…).
  - `Memoria`: sabía el tema pero no recordaba el detalle.
  - `Suerte`: la acerté sin saber por qué (cuenta como error).
- Cada fila nueva va en su propia línea y termina en `|`.

## Registro

| Fecha | Fuente | Tema | Mi respuesta | Correcta | Por qué fallé |
|---|---|---|---|---|---|
| 2026-12-11 | Quiz día 1 | S1 · DESCRIBE | DESC es DDL | Comando de SQL*Plus/SQL Developer, no SQL | Concepto: confundí DESC (DESCRIBE) con DESC de ORDER BY (descendente) |
| 2026-12-11 | Ejercicio E09 | S1 · Alias | `as Pago mensual total` | `as "Pago mensual total"` | Trampa: alias con espacios necesita comillas dobles |
| 2026-12-11 | Ejercicio E18 | S1 · Concatenación | Consulté EMPLOYEES sin department_name | DEPARTMENTS, 27 filas | Lectura: no leí bien la tabla ni el formato pedido |
| 2026-12-12 | Quiz día 2 q9 | S1 · WHERE textos | 1 fila con 'king' | 0 filas | Concepto: los DATOS distinguen mayúsculas; 'king' ≠ 'King' |
| 2026-12-12 | Quiz día 2 q13 | S1 · IN con NULL | IN (10, NULL) = 0 filas | Solo las del 10 | Concepto: IN = OR; basta un TRUE. El problema es NOT IN (= AND) |
| 2026-12-12 | Ejercicio W08 | S1 · Comparación | > | >= | Lectura: "desde / a partir de / at least" = >= |
| 2026-12-12 | Ejercicio W18 | S1 · NOT IN | Expliqué con OR | NOT IN = AND de <> | Concepto: NOT IN se convierte en AND; con NULL da UNKNOWN |
| 2026-12-12 | Ejercicio W25 | S1 · LIKE | Creí que _ buscaba un guion bajo | _ = comodín de 1 carácter | Concepto: para _ o % literal hace falta ESCAPE |
| 2026-12-12 | Ejercicios W12, W25, W32 | S1 · Sintaxis | Faltó ; o WHERE | Consulta completa | Lectura: revisar FROM, WHERE y ; antes de dar una consulta por buena |
| 2026-12-13 | Ejercicios F06, F07, F09 | S1 · FETCH/OFFSET | Paginé sin ORDER BY | ORDER BY + OFFSET/FETCH | Concepto: sin ORDER BY las filas no están garantizadas; me salió bien por suerte |
| 2026-12-13 | Ejercicio F08 | S1 · WITH TIES | FETCH FIRST 2 ROWS WITH TIES | FETCH FIRST 1 ROW WITH TIES | Lectura: usé un dato que ya sabía; el "más reciente" es 1 fila + empates |
| 2026-12-13 | Ejercicio O04 | S1 · ORDER BY posición | Ordené por columna y usé FETCH | ORDER BY 3 DESC, 1 | Lectura: no hice lo que pedía el enunciado |
| 2026-12-13 | Ejercicio V08 | S1 · Variables | No volví a SET DEFINE ON | SET DEFINE ON al terminar | Trampa: DEFINE OFF apaga la sustitución para todo lo que sigue (V09 dio ORA-00911) |
| 2026-12-13 | Ejercicio V06 | S1 · Variables | define dep / &dept | Mismo nombre en ambos | Lectura: nombres de variable distintos, por eso preguntó |
| 2026-12-13 | Ejercicio F10 | S1 · ROWNUM | No expliqué el orden | ROWNUM antes de ORDER BY | Concepto: ROWNUM filtra antes de ordenar; no sirve para top N |
| 2026-12-16 | Simulacro S1 s9 | S1 · Precedencia AND/OR | 1 fila | 3 filas | Concepto: creí que el AND filtra primero y el OR trabaja con lo que queda. La precedencia solo pone paréntesis; cada fila se evalúa completa |
| 2026-12-16 | Simulacro S1 s30 | S1 · Lógica con NULL | 2 filas | 4 filas | Concepto: hay que evaluar fila por fila con T/F/U; con OR basta una T |
| 2026-12-16 | Simulacro S1 s16 | S1 · Alias en WHERE | Funciona | ORA-00904 | Memoria: ya lo sabía (W09). FROM → WHERE → SELECT → ORDER BY |
| 2026-12-16 | Simulacro S1 s19 | S1 · Alias | AS 'Nombre' | AS "Nombre Completo" | Memoria: comillas simples = texto; dobles = alias |
| 2026-12-16 | Simulacro S1 s20 | S1 · Fechas | 1 de marzo | 2 de marzo | Trampa: conté febrero con 30 días; fecha + n son días reales |
| 2026-12-16 | Simulacro S1 s21 | S1 · Fechas | 30 | 28 | Trampa: fecha - fecha = días reales del mes de inicio |
| 2026-12-16 | Simulacro S1 s22 | S1 · Operador q | It's[ ok] | It's ok | Concepto: los delimitadores de q no aparecen en el resultado |
| 2026-12-16 | Simulacro S1 s26 | S1 · Variables | VERIFY evita que && guarde | VERIFY solo muestra old/new | Concepto: VERIFY = ver; DEFINE = funcionar |
| 2026-12-16 | Quiz funciones c5 | S2 · LENGTH | 0 | NULL | Trampa: en Oracle '' = NULL |
| 2026-12-16 | Quiz funciones c8 | S2 · TRIM | C | ORA-30001 | Concepto: TRIM acepta un solo carácter; LTRIM/RTRIM aceptan un conjunto |
| 2026-12-16 | Quiz funciones c10 | S2 · REPLACE | BANANA | BXXA | Concepto: REPLACE cambia todas las apariciones |
| 2026-12-16 | Quiz funciones c14 | S2 · UPPER + = | 4 | 3 | Lectura: = compara el texto completo; Anabel no es Ana |
| 2026-12-16 | Ejercicio C17 | S2 · REPLACE | replace(phone, '-', '.') | replace(phone, '.', '-') | Lectura: REPLACE(texto, busco, pongo); invertí los argumentos |
| 2026-12-16 | Ejercicio C12 | S2 · INSTR | Sin LOWER | instr(lower(last_name), 'ss') | Lectura: "sin importar mayúsculas" = función sobre la columna |
| 2026-12-16 | Ejercicio C08 | Sintaxis | Faltó ; | Terminar cada consulta con ; | Lectura (3.ª vez: W12, F07, C08): probar el archivo con F5 antes del commit |
| 2026-12-17 | Simulacro S1-B b4 | S1 · Comparación | Kim y Bob | Bob | Lectura: 3000 > 3000 es FALSE |
| 2026-12-17 | Simulacro S1-B b6 | S1 · NOT con NULL | 1 | 2 | Concepto: NOT F = T (Lee y Bob); NOT U = U |
| 2026-12-17 | Simulacro S1-B b13 | S1 · ORDER BY NULL | Lee o Bob | Max | Concepto: ASC pone los NULL al final |
| 2026-12-17 | Simulacro S1-B b16 | S1 · Alias en ORDER BY | Error | 2 filas | Trampa al revés: el alias sí sirve en ORDER BY; vi una trampa que no existía |
| 2026-12-17 | Simulacro S1-B b21 | S2 · TRIM | Kim | im | Concepto: TRIM quita todas las repeticiones del extremo |
| 2026-12-17 | Simulacro S1-B b24 | S2 · CONCAT con NULL | NULL | Kim | Concepto: CONCAT igual que \|\|, ignora NULL |
| 2026-12-17 | Simulacro S1-B b27 | S1 · = NULL | DISTINCT fuera de lugar | = NULL es válido | Repetido (2.ª vez): = NULL no es error de sintaxis |
| 2026-12-17 | Simulacro S1-B b28 | S1 · Variables | Pide el valor | No pide; error en el servidor | Repetido (2.ª vez): DEFINE OFF apaga la sustitución |
| 2026-12-17 | Simulacro S1-B b29 | S1 · ROWNUM | Siempre el top 2 | 2 cualesquiera | Repetido (2.ª vez): ROWNUM se asigna antes de ORDER BY |
| 2026-12-17 | Simulacro S1-B b30 | S1 · NULL con AND | 3 | 2 | Concepto: Max dept NULL, U AND T = U |
| 2026-12-17 | Ejercicio N07 | S2 · ROUND | trunc(salary,-2)*12 | round(salary*12,-3) | Concepto: función, nivel y orden equivocados |
| 2026-12-17 | Ejercicios N03, N04, D09 | Sintaxis | Faltó ; / coma sobrante | Probar con F5 | Lectura (6.ª vez): F5 obligatorio antes del commit |
| 2026-12-17 | Taller NULL z11 | S1 · DISTINCT con NULL | 2 | 3 | Concepto: DISTINCT deja el NULL como una fila |
| 2026-12-17 | Taller NULL z13 | S1 · = NULL | Error de sintaxis | Se ejecuta, 0 filas | Repetido (3.ª vez): = NULL es válido; lo ejecuté para verlo |
| 2026-12-17 | Quiz número/fecha n14 | S2 · LAST_DAY | 2024-02-28 | 2024-02-29 | Memoria: año múltiplo de 4 = bisiesto (2024, 2028) |
| 2026-12-18 | Espiral 1 e3, e5 | S2 · FLOOR/CEIL | 0 y 4 | -1 y 5 | Concepto: FLOOR baja y CEIL sube en la recta; cualquier decimal cuenta |
| 2026-12-18 | Espiral 1 e11 | S2 · TRUNC fecha | 2026-09-01 | 2026-01-01 | Lectura: YEAR = 1 de enero; MONTH = día 1 del mes |
| 2026-12-18 | Espiral 1 f5 | S1 · Literales | Part:Gear… | Part: Gear… | Lectura: el espacio estaba dentro de 'Part: ' |
| 2026-12-18 | Espiral 1 f7 | S1 · Alias en WHERE | Funciona | Falla | Repetido (4.ª vez): FROM → WHERE → SELECT |
| 2026-12-18 | Espiral 1 f12 | S1 · Literales | Falla | 4 filas con 'OK' | Concepto: un literal se repite en cada fila |
| 2026-12-18 | Espiral 1 x1 | S1 · = NULL | Error de sintaxis | 0 filas | Repetido (4.ª vez): ver tarjeta t1 cada día |
| 2026-12-18 | Espiral 1 x2 | S1 · DISTINCT NULL | 4 | 3 | Repetido (2.ª vez): el NULL es una fila; no hay dos 10 distintos |
| 2026-12-18 | Quiz conversión v2 | S2 · TO_CHAR Month | 3 | 9 | Repetido de K05: sin fm hay relleno hasta 9 |
| 2026-12-18 | Quiz conversión v4 | S2 · TO_CHAR número | ### | ' $1,234.50' | Concepto: # solo si sobran dígitos enteros; 1234 cabe en 9,999 |
| 2026-12-18 | Quiz conversión v6 | S2 · PR / MI | 25- | <25> | Memoria: PR = < >; MI = menos a la derecha |
| 2026-12-18 | Quiz conversión v7 | S2 · TO_NUMBER | 1234 | Falla | Repetido de K14: con coma hace falta el formato |
| 2026-12-18 | Quiz conversión v14 | S2 · fx | Funciona | Falla | Repetido de K18: fx = coincidencia exacta |
| 2026-12-19 | Espiral 2 h3 | S2 · TO_CHAR número | 0.75 | .75 | Concepto: 9 no muestra ceros; 0 sí |
| 2026-12-19 | Espiral 2 h6 | S2 · TO_NUMBER | $1500 | 1500 | Concepto: TO_NUMBER devuelve un NUMBER, sin símbolos |
| 2026-12-19 | Espiral 2 h7 | S2 · RR | 1949 | 2049 | Memoria: 00–49 → 20xx; 50–99 → 19xx |
| 2026-12-19 | Espiral 2 h11 | S2 · TO_CHAR Day | Los del lunes | 0 filas | Concepto: Day tiene relleno igual que Month; usar fmDay |
| 2026-12-19 | Espiral 2 h12 | S2 · AM/PM | 02:05 AM | 02:05 PM | Concepto: AM en el formato se ajusta a la hora real |
| 2026-12-19 | Espiral 2 g1, g2 | S1 · NULL en la fila | Conté a Emma | Emma no sale | Lectura: no marqué el NULL del Exhibit (paso 0) |
| 2026-12-19 | Espiral 2 g8 | S1 · Precedencia | 0 | 2 | Concepto: SciFi OR (Kids AND …); Dune y Ubik salen por SciFi |
| 2026-12-19 | Espiral 2 g12 | S1 · IS NULL | 0 filas | Emma | Lectura: no vi el price NULL de Emma (paso 0) |
| 2026-12-19 | Espiral 2 y1 | S1 · DISTINCT NULL | 3 | 4 | Repetido (3.ª vez): el NULL es una fila |
| 2026-12-19 | Espiral 2 y6 | S2 · TO_CHAR ### | ### es error | No es error | Concepto: un número que no cabe muestra #, no falla |
| 2026-12-19 | Quiz generales n5 | S2 · NULLIF | Devuelve NULL | Falla | Memoria: el 1.er argumento de NULLIF no puede ser el literal NULL |
| 2026-12-19 | Ejercicio G02 | S2 · Aritmética | * en vez de + | salary*12 + … | Lectura: revisar operadores antes de ejecutar |
| 2026-12-20 | Tarjetas u1 | S1 · <> con NULL | Sí sale | No sale | Repetido: NULL no es distinto de nada; paso 0 |
| 2026-12-20 | Quiz errores habituales a7 | S2 · TO_CHAR Month | OK | 0 filas | Repetido (3.ª vez: v2, h11, a7): sin fm, Month y Day tienen espacios al final |
| 2026-12-20 | Quiz errores habituales a10 | S1 · Variables | Pide x | No pide; error en el servidor | Repetido (3.ª vez): DEFINE OFF apaga el &. VERIFY = ver; DEFINE = funcionar |
| 2026-12-20 | Simulacro errores b5 | S1 · NULL con AND | 1 | 2 | Concepto: con AND hacen falta las dos T; Lamp y Rug cumplen las dos |
| 2026-12-20 | Simulacro errores b6 | S1 · NOT con NULL | 4 | 3 | Concepto: NOT U = U; Desk (stock NULL) no sale |
| 2026-12-20 | Simulacro errores b7 | S1 · IN con NULL | 0 | 2 | Repetido (2.ª vez, q13): IN = OR y funciona normal; el de 0 filas es NOT IN |
| 2026-12-20 | Simulacro errores b9, b10 | S1 · FETCH con NULL | Lamp y Rug / Desk y Lamp | Mug / Pen y Desk | Lectura: el Exhibit solo traía precios; buscar los nombres en la tabla completa. En ASC el NULL va al final; en DESC, primero |
| 2026-12-20 | Simulacro errores b17 | S2 · Bisiesto | 28 | 29 | Repetido (2.ª vez, n14): 2028 es múltiplo de 4 |
| 2026-12-20 | Ejercicio R12 | Sintaxis | Coma después de 'SA_REP' | Sin coma entre condiciones | Lectura: las condiciones se unen con AND/OR, no con comas |
| 2026-12-20 | Ejercicio R18 | S2 · TO_DATE | TO_CHAR('01-FEB-49', …) | TO_DATE('01-FEB-49', …) | Concepto: texto → fecha es TO_DATE; fecha → texto es TO_CHAR |
| 2026-12-20 | Ejercicio R20 | S2 · LTRIM | trim('KiKim', 'Ki') | ltrim('KiKim', 'Ki') | Concepto: TRIM no acepta coma con un conjunto; eso es LTRIM/RTRIM |
| 2026-12-20 | Ejercicio R19 | Sintaxis | selectto_char | select to_char | Lectura: falta el espacio; probar con F5 |
| 2026-12-21 | Espiral 3 q3 | S2 · INSTR | 6 | 4 | Concepto: el 3.er argumento es desde dónde busca; el 4.º es la ocurrencia |
| 2026-12-21 | Espiral 3 q6 | S2 · RPAD | def | abc | Concepto: LPAD y RPAD recortan conservando el inicio |
| 2026-12-21 | Espiral 3 c4 | S1 · NOT con NULL | 3 | 1 | Repetido (3.ª vez): NOT U = U; las filas con NULL no salen |
| 2026-12-21 | Espiral 3 c5 | S1 · AND con NULL | 0 | 1 | Lectura: 0 >= 0 es TRUE; Eva cumple las dos |
| 2026-12-21 | Quiz grupos k8 | S3 · HAVING | 2 | 1 | Concepto: SUM ignora el NULL dentro del grupo; N suma 100, no más |
| 2026-12-21 | Ejercicio A11 | Sintaxis | Faltó ; | Con ; | Lectura: F5 antes del commit |
| 2026-12-22 | Espiral 4 s7 | S2 · MONTHS_BETWEEN | -3 | 3 | Concepto: primera menos segunda; si la primera es mayor, da positivo |
| 2026-12-22 | Espiral 4 s10 | S2 · ROUND YEAR | 2026-01-01 | 2027-01-01 | Concepto: el 1 de julio ya sube al año siguiente |
| 2026-12-22 | Espiral 4 x1 | S1 · NOT con NULL | 3 | 2 | Repetido (4.ª vez): quitar el NOT y voltear la condición antes de evaluar |
| 2026-12-22 | Espiral 4 x6 | S1 · IN con NULL | 0 filas | La orden 1 | Confusión: lo tomé como NOT IN; IN = OR, NOT IN = AND |
| 2026-12-22 | Quiz joins j5 | S3 · Alias de tabla | Funciona | Falla | Concepto: con alias, el nombre de la tabla ya no sirve |
| 2026-12-22 | Quiz joins j11 | S3 · USING | Falla | Eva | Concepto: solo la columna del USING va sin prefijo |
| 2026-12-22 | Quiz joins j12 | S3 · JOIN y GROUP BY | Con HR 0 | Sin HR | Concepto: el INNER JOIN quita filas antes de agrupar |
| 2026-12-22 | Ejercicio J15 | Sintaxis | mon | m on | Lectura: F5 antes del commit |
| 2026-12-23 | Espiral 5 a2 | S3 · NATURAL JOIN | 1 | 0 | Concepto: NULL contra un valor no es pareja (U) |
| 2026-12-23 | Espiral 5 a7 | S3 · USING | 7 columnas | 6 | Concepto: con USING la columna común sale una vez |
| 2026-12-23 | Espiral 5 a10 | S3 · NATURAL JOIN | Falla | 6 filas | Concepto: sin columnas comunes es producto cartesiano |
| 2026-12-23 | Espiral 5 a12 | S3 · NATURAL JOIN | C y D | A y C | Concepto: NATURAL JOIN no acepta USING ni ON |
| 2026-12-23 | Espiral 5 b5 | S2 · TO_NUMBER | 1000 | Falla | Concepto: con $ o comas necesita formato |
| 2026-12-23 | Espiral 5 b6 | S2 · TO_DATE | 28 feb | Falla | Concepto: Oracle no corrige fechas imposibles |
| 2026-12-23 | Espiral 5 b11 | S2 · TO_CHAR SPTH | TWENTY-THIRD | Twenty-Third | Concepto: Dd da mayúscula inicial; DD todo en mayúscula |
| 2026-12-23 | Espiral 5 c2 | S1 · IN con NULL | Filas 2 y 4 | Fila 4 | Repetido (4.ª vez): NULL = NULL es U |
| 2026-12-23 | Espiral 5 c3 | S1 · NOT IN con NULL | Filas 1 y 3 | 0 filas | Repetido: NULL en la lista de NOT IN = 0 filas |
| 2026-12-23 | Quiz outer o5 | S3 · OUTER y COUNT | HR 0 | HR 1 | Concepto: COUNT(*) cuenta la fila rellenada |
| 2026-12-23 | Quiz outer o7 | S3 · ON en OUTER | 1 | 3 | Concepto: con la condición en el ON, la jefa sale entera |
| 2026-12-23 | Quiz outer o8 | S3 · WHERE en OUTER | 3 | 1 | Concepto: el WHERE filtra después y quita los NULL |
| 2026-12-23 | Quiz outer o13 | S3 · RIGHT JOIN | Tom | HR | Concepto: no sabía qué tabla queda NULL; la opcional sin pareja desaparece |
| 2026-12-23 | Ejercicio J36 | S3 · (+) | INNER | LEFT | Concepto: el (+) marca la tabla que se rellena |
| 2026-12-24 | Quiz día 4 q10 | S3 · Non-equijoin | 3 | 4 | Concepto: rangos que se traslapan duplican filas |
| 2026-12-24 | Espiral 6 d9 | S3 · (+) | IA | Caro | Concepto: el (+) "pone los NULL"; la otra tabla se conserva |
| 2026-12-24 | Espiral 6 d11 | S3 · ON en OUTER | 3 | 4 | Concepto: condición sobre la jefa en el ON no la filtra |
| 2026-12-24 | Espiral 6 e4 | S2 · NULLIF | 2000 | NULL | Concepto: iguales → NULL |
| 2026-12-24 | Espiral 6 e7 | S2 · CASE con NULL | Medio | NULL | Concepto: NULL > x es U; sin ELSE da NULL |
| 2026-12-24 | Espiral 6 e8 | S2 · DECODE | Con | Sin | Concepto: DECODE sí iguala NULL con NULL |
| 2026-12-24 | Espiral 6 e9 | S2 · CASE simple | Sin | Con | Concepto: CASE simple usa =; nunca encuentra NULL |
| 2026-12-24 | Espiral 6 e12 | S2 · NVL2 | A y B | B y D | Concepto: NVL2 no NULL → 2.º argumento |
| 2026-12-24 | Espiral 6 x1 | S1 · IN con NULL | 0 filas | Fila 1 | Repetido (5.ª vez): buscar primero la palabra NOT |
| 2026-12-24 | Espiral 6 x5 | S3 · NULL en joins | 0 | 1 | Concepto: 1 = 1 sí es pareja; solo los NULL no se unen |
| 2026-12-24 | Refuerzo f4 | S3 · LEFT JOIN | Las dos | NULL / 13 | Concepto: la jefa es la que va antes del LEFT |
| 2026-12-24 | Refuerzo f9 | S3 · OUTER y COUNT(*) | Sin Caro | Caro 1 | Repetido (2.ª vez): COUNT(*) cuenta la fila rellenada |
| 2026-12-24 | Refuerzo f10 | S3 · ON en OUTER | 1 | 3 | Repetido: parejas con todo el ON y después la jefa sin pareja |
| 2026-12-24 | Refuerzo f11 | S3 · WHERE en OUTER | 1 | 2 | Repetido: join primero y después tachar con el WHERE |
| 2026-12-24 | Ejercicios J51, J54, J57 | Sintaxis | Faltó ; / vacío | Con ; | Lectura: F5 antes de mandar |
| 2026-12-24 | Ejercicio J59 | S3 · Cartesiano | e = e | e = d | Concepto: una columna igual a sí misma no une nada |
## Resumen por tema

Actualizar cada sábado después del simulacro.

| Tema | Errores | Último error | ¿Dominado? |
|---|---|---|---|
| Simulacro S1 (16 dic) | 22/30 (73 %), ~18/30 sin suerte | Precedencia AND/OR y lógica con NULL | No |
| Refuerzo S1 + funciones (16 dic) | 14/14 (100 %), con el método fila por fila | Precedencia y NULL corregidos | En progreso |
| Simulacro S1-B (17 dic) | 20/30 (67 %) | NULL (4), repetidos (3), lectura (2), trampa inexistente (1) | No |
| Taller de NULL (17 dic) | 12/14 (86 %) | DISTINCT con NULL, = NULL | En progreso |
| Quiz número y fecha (17 dic) | 13/14 (93 %) | Bisiesto | Sí |
| Espiral 1 (18 dic) | 22/30 (73 %) | A: 3, B: 3, C: 2. Hecho de noche | No |
| Quiz conversión (18 dic) | 9/14 (64 %) | Fallé lo mismo que había ejecutado en K05, K14 y K18 | No |
| Tarjetas 1 (18 dic) | 16/16 (100 %) | — | Sí |
| Espiral 2 (20 dic, 00:00) | 19/30 (63 %) | A: 5, B: 4, C: 2. 4 errores por NULL en la fila. Hecho de madrugada | No |
| Quiz funciones generales (19 dic) | 13/14 (93 %) | NULLIF con literal NULL | Sí |
| Tarjetas 2 (20 dic) | 10/11 (91 %) | <> con NULL | En progreso |
| Quiz errores habituales (20 dic) | 12/14 (86 %) | Month con relleno, DEFINE OFF | En progreso |
| Simulacro de errores (20 dic) | 24/30 (80 %) | NULL con AND/NOT/IN, bisiesto | En progreso |
| Espiral 3 (21 dic) | 26/30 (87 %) | INSTR, RPAD, NOT y AND con NULL | En progreso |
| Quiz funciones de grupo (21 dic) | 13/14 (93 %) | HAVING con NULL en el grupo | Sí |
| Espiral 4 (22 dic) | 26/30 (87 %) | MONTHS_BETWEEN, ROUND YEAR, NOT e IN con NULL | En progreso |
| Quiz joins 1 (22 dic) | 11/14 (79 %) | Alias con USING, alias de tabla, JOIN con GROUP BY | No |
| Espiral 5 (23 dic) | 21/30 (70 %) | NATURAL y USING, TO_NUMBER/TO_DATE, IN y NOT IN con NULL | No |
| Quiz OUTER JOIN (23 dic) | 10/14 (71 %) | Qué tabla queda NULL, COUNT(*), ON vs WHERE | No |
| Quiz CROSS y non-equijoin (24 dic) | 13/14 (93 %) | Rangos traslapados | Sí |
| Espiral 6 (24 dic) | 21/30 (70 %) | Funciones con NULL, ON vs WHERE, (+), IN con NULL | No |
| Refuerzo qué tabla queda NULL (24 dic) | 8/12 (67 %) | ON vs WHERE, COUNT(*) | No |
## Errores que se repiten (bloque C)

Salen de esta lista cuando los acierto 2 veces seguidas.

| Error | Veces | Estado |
|---|---|---|
| = NULL es válido (0 filas, no error) | 4 | Acertado 2 seguidas (19 y 20 dic): sale |
| Alias en WHERE falla | 4 | Acertado 2 seguidas (19 y 20 dic): sale |
| DISTINCT deja el NULL como una fila | 3 | Acertado el 20 dic: falta 1 |
| DEFINE OFF apaga el & | 3 | Sigue |
| Month y Day sin fm tienen espacios | 3 | Sigue |
| IN con NULL funciona como OR | 2 | Sigue |
| Bisiesto (múltiplo de 4) | 2 | Sigue |
| <> con una fila NULL: no sale | 2 | Acertado el 20 dic: falta 1 |
| ROWNUM antes de ORDER BY | 2 | Acertado 2 seguidas: sale |
| Error | Veces | Estado |
|---|---|---|
| = NULL es válido (0 filas, no error) | 4 | Sale (acertado 19 y 20 dic) |
| Alias en WHERE falla | 4 | Sale (acertado 19 y 20 dic) |
| ROWNUM antes de ORDER BY | 2 | Sale |
| DISTINCT deja el NULL como una fila | 3 | Acertado 20 dic: falta 1 |
| <> con una fila NULL: no sale | 2 | Acertado 20 dic: falta 1 |
| DEFINE OFF apaga el & | 3 | Acertado 21 dic: falta 1 |
| Month y Day sin fm tienen espacios | 3 | Acertado 21 dic: falta 1 |
| IN con NULL funciona como OR | 2 | Acertado 21 dic: falta 1 |
| Bisiesto (múltiplo de 4) | 2 | Acertado 21 dic: falta 1 |
| NOT con NULL: la fila no sale | 3 | Sigue |
| AND con NULL: necesita dos T | 2 | Sigue |
| Error | Veces | Estado |
|---|---|---|
| = NULL es válido (0 filas, no error) | 4 | Sale |
| Alias en WHERE falla | 4 | Sale |
| ROWNUM antes de ORDER BY | 2 | Sale |
| DISTINCT deja el NULL como una fila | 3 | Sale (acertado 20 y 22 dic) |
| <> con una fila NULL: no sale | 2 | Sale (acertado 20 y 22 dic) |
| Month y Day sin fm tienen espacios | 3 | Sale (acertado 21 y 22 dic) |
| DEFINE OFF apaga el & | 3 | Acertado 21 dic: falta 1 |
| Bisiesto (múltiplo de 4) | 2 | Acertado 21 dic: falta 1 |
| AND con NULL: necesita dos T | 2 | Acertado 22 dic: falta 1 |
| NOT con NULL: la fila no sale | 4 | Sigue (truco: quitar el NOT) |
| IN con NULL funciona como OR | 3 | Sigue (lo confundo con NOT IN) |
| Alias de tabla y USING | 2 | Nuevo |
| DEFINE OFF apaga el & | 3 | Sale (acertado 21 y 23 dic) |
| Bisiesto (múltiplo de 4) | 2 | Sale (acertado 21 y 23 dic) |
| AND con NULL: necesita dos T | 2 | Sale (acertado 22 y 23 dic) |
| NOT con NULL: la fila no sale | 4 | Acertado 23 dic con el truco: falta 1 |
| IN con NULL funciona como OR | 4 | Sigue (NULL = NULL es U) |
| NOT IN con NULL en la lista: 0 filas | 2 | Nuevo en bloque C |
| Qué tabla queda NULL en OUTER JOIN | 1 | Nuevo (método de las 3 preguntas) |
| ON vs WHERE en OUTER JOIN | 2 | Nuevo |
| NOT con NULL: la fila no sale | 4 | Sale (acertado 23 y 24 dic) |
| NOT IN con NULL en la lista: 0 filas | 2 | Acertado 24 dic: falta 1 |
| Prefijo en la columna del USING | 3 | Acertado 23 y 24 dic: sale |
| IN con NULL funciona como OR | 5 | Sigue (buscar primero el NOT) |
| ON vs WHERE en OUTER JOIN | 6 | Sigue (procedimiento en papel) |
| COUNT(*) en OUTER JOIN cuenta la fila rellenada | 2 | Nuevo en bloque C |
| Qué tabla queda NULL / lado del (+) | 3 | Sigue |
| DECODE vs CASE simple con NULL | 2 | Nuevo en bloque C |
| NULLIF iguales → NULL / NVL2 no NULL → 2.º | 2 | Nuevo en bloque C |