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
## Resumen por tema
Actualizar cada sábado después del simulacro.

| Tema | Errores | Último error | ¿Dominado? |
|---|---|---|---|
| | | | |
