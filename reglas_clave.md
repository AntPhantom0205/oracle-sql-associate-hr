# Reglas clave

Resumen de las reglas que más me cuestan. Lo leo los martes y antes de cada simulacro.

## NULL

1. Aritmética con NULL da NULL. 1000 + NULL = NULL. NULL * 0 = NULL.
2. || y CONCAT ignoran el NULL. 'Kim' || NULL = 'Kim'. CONCAT('Kim', NULL) = 'Kim'.
3. Cualquier comparación con NULL da UNKNOWN: =, <>, >, <, LIKE, BETWEEN, IN.
4. WHERE solo deja pasar TRUE. UNKNOWN y FALSE no salen.
5. Para buscar NULL: IS NULL o IS NOT NULL. Escribir = NULL no da error, pero devuelve 0 filas.
6. AND: un FALSE gana a todo. T AND U = U. F AND U = F.
7. OR: un TRUE gana a todo. T OR U = T. F OR U = U.
8. NOT U = U. NOT no rescata los NULL.
9. IN (10, NULL) funciona como un OR, así que sí devuelve los 10.
10. NOT IN con NULL en la lista devuelve 0 filas.
11. NOT IN tampoco devuelve las filas que tienen NULL en la columna.
12. DISTINCT junta todos los NULL en una sola fila.
13. ORDER BY ASC pone los NULL al final. DESC los pone al principio. Se cambia con NULLS FIRST o NULLS LAST.
14. En Oracle '' es NULL. LENGTH('') = NULL. Un REPLACE que deja el texto vacío da NULL.
15. Casi todas las funciones con un argumento NULL devuelven NULL: UPPER(NULL), LENGTH(NULL), ROUND(NULL).

## Método para preguntas con condiciones

1. Poner paréntesis alrededor de cada AND (AND va antes que OR).
2. Hacer una tabla: una fila por registro y una columna por condición, con T, F o U.
3. Combinar según los paréntesis y contar solo las T.

## Errores que ya cometí dos veces

- SET VERIFY OFF solo oculta las líneas old/new; igual pide el valor. SET DEFINE OFF apaga la sustitución y el & llega tal cual al servidor.
- ROWNUM se asigna antes del ORDER BY. ROWNUM <= 2 con ORDER BY no da el top 2. ROWNUM > 1 y ROWNUM = 2 dan 0 filas.
- El alias no sirve en WHERE, pero sí en ORDER BY. Si tiene comillas dobles, hay que escribirlo igual.
- Las comillas simples son para texto; las dobles, para alias.
- TRIM acepta un solo carácter y quita todas sus repeticiones del extremo. LTRIM y RTRIM aceptan varios.
- Leer bien > contra >=. 3000 > 3000 es FALSE.

## Antes de cada commit

- Ejecutar el archivo completo con F5. Solo pueden fallar los ejercicios PREDICE.