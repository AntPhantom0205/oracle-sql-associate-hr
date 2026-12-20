# Cuaderno de errores

Cada pregunta o ejercicio que falle, con su tema y la razón.
En la semana 8 el repaso se hace solo con este archivo.

## Cómo llenarlo
- **Fuente:** ejercicios del día, mini simulacro, simulacro 1–6.
- **Tema:** usar el nombre de la semana (ej. `S1 · DISTINCT`, `S3 · OUTER JOIN`).
- **Por qué fallé:** una de estas causas, más una nota corta:
  - `Concepto`: no sabía o entendí mal la regla.
  - `Lectura`: leí mal la pregunta o una opción.
  - `Trampa`: caí en una trampa típica (NULL, precedencia, sintaxis 23ai…).
  - `Memoria`: sabía el tema pero no recordaba el detalle.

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
Actualizar cada sábado después del simulacro.
| 2026-12-16 | Ejercicio C17 | S2 · REPLACE | replace(phone, '-', '.') | replace(phone, '.', '-') | Lectura: REPLACE(texto, busco, pongo); invertí los argumentos |
| 2026-12-16 | Ejercicio C12 | S2 · INSTR | Sin LOWER | instr(lower(last_name), 'ss') | Lectura: "sin importar mayúsculas" = función sobre la columna |
| 2026-12-16 | Ejercicio C08 | Sintaxis | Faltó ; | Terminar cada consulta con ; | Lectura (3.ª vez: W12, F07, C08): probar el archivo con F5 antes del commit |
| 2026-12-17 | Simulacro S1-B b4 | S1 · Comparación | Kim y Bob | Bob | Lectura: 3000 > 3000 es FALSE |
| 2026-12-17 | Simulacro S1-B b6 | S1 · NOT con NULL | 1 | 2 | Concepto: NOT F = T (Lee y Bob); NOT U = U |
| 2026-12-17 | Simulacro S1-B b13 | S1 · ORDER BY NULL | Lee o Bob | Max | Concepto: ASC pone los NULL al final |
| 2026-12-17 | Simulacro S1-B b16 | S1 · Alias en ORDER BY | Error | 2 filas | Trampa al revés: el alias sí sirve en ORDER BY; vi una trampa que no existía |
| 2026-12-17 | Simulacro S1-B b21 | S2 · TRIM | Kim | im | Concepto: TRIM quita todas las repeticiones del extremo |
| 2026-12-17 | Simulacro S1-B b24 | S2 · CONCAT con NULL | NULL | Kim | Concepto: CONCAT igual que ||, ignora NULL |
| 2026-12-17 | Simulacro S1-B b27 | S1 · = NULL | DISTINCT fuera de lugar | = NULL es válido | Repetido (2.ª vez): = NULL no es error de sintaxis |
| 2026-12-17 | Simulacro S1-B b28 | S1 · Variables | Pide el valor | No pide; error en el servidor | Repetido (2.ª vez): DEFINE OFF apaga la sustitución |
| 2026-12-17 | Simulacro S1-B b29 | S1 · ROWNUM | Siempre el top 2 | 2 cualesquiera | Repetido (2.ª vez): ROWNUM se asigna antes de ORDER BY |
| 2026-12-17 | Simulacro S1-B b30 | S1 · NULL con AND | 3 | 2 | Concepto: Max dept NULL, U AND T = U |
| 2026-12-17 | Ejercicio N07 | S2 · ROUND | trunc(salary,-2)*12 | round(salary*12,-3) | Concepto: función, nivel y orden equivocados |
| 2026-12-17 | Ejercicios N03, N04, D09 | Sintaxis | Faltó ; / coma sobrante | Probar con F5 | Lectura (6.ª vez): F5 obligatorio antes del commit |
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
| 2026-12-18 | Quiz conversión v14 | S2 · fx | Funciona | Falla | Repetido de K18: fx = coincidencia exacta || 2026-12-19 | Espiral 2 h3 | S2 · TO_CHAR número | 0.75 | .75 | Concepto: 9 no muestra ceros; 0 sí |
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
| Tema | Errores | Último error | ¿Dominado? |
|---|---|---|---|
| Simulacro S1 (16 dic) | 22/30 (73 %), ~18/30 sin suerte | Precedencia AND/OR y lógica con NULL | No |
| Refuerzo S1 + funciones (16 dic) | 14/14 (100 %), con el método fila por fila | Precedencia y NULL corregidos | En progreso |
| Simulacro S1-B (17 dic) | 20/30 (67 %) | NULL (4), repetidos (3), lectura (2), trampa inexistente (1) | No |
| Espiral 1 (18 dic) | 22/30 (73 %) | A: 3, B: 3, C: 2. Hecho de noche | No |
| Quiz conversión (18 dic) | 9/14 (64 %) | Fallé lo mismo que había ejecutado en K05, K14 y K18 | No || Espiral 2 (20 dic, 00:00) | 19/30 (63 %) | A: 5, B: 4, C: 2. 4 errores por NULL en la fila. Hecho de madrugada | No |
| Quiz funciones generales (19 dic) | 13/14 (93 %) | NULLIF con literal NULL | Sí |