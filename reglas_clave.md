# Reglas clave

Resumen de las reglas que más me cuestan. Lo leo los martes y antes de cada simulacro.

## NULL

1. Aritmética con NULL da NULL. 1000 + NULL = NULL. NULL * 0 = NULL.
2. || y CONCAT ignoran el NULL. 'Kim' || NULL = 'Kim'. CONCAT('Kim', NULL) = 'Kim'.
3. Cualquier comparación con NULL da UNKNOWN: =, <>, >, <, LIKE, BETWEEN, IN. Incluso NULL = NULL es UNKNOWN (por eso un NULL tampoco es pareja en un join).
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
## OUTER JOIN

### Qué tabla queda NULL (método de las 3 preguntas)
1. ¿Cuál es la jefa? LEFT = la escrita antes; RIGHT = la escrita después. El ON no importa.
2. Las filas de la jefa sin pareja salen, con NULL en las columnas de la opcional.
3. Las filas de la opcional sin pareja desaparecen (salvo en FULL).
- Con (+): el (+) marca directamente la tabla que se rellena con NULL.

### Trampas
- FULL = parejas + sobrantes de los dos lados (no es LEFT + RIGHT).
- Sin pareja: LEFT JOIN + IS NULL sobre la llave primaria de la tabla opcional.
- COUNT(*) y COUNT(col de la tabla jefa) dan 1 en un grupo vacío; COUNT(col de la opcional) da 0.
- SUM y AVG de un grupo vacío dan NULL: usar NVL(SUM(...), 0).
- Condición sobre la tabla opcional: en el ON la jefa sale entera; en el WHERE se rompe el LEFT (salvo IS NULL).
- Condición sobre la tabla jefa en el ON no la filtra.
- Un JOIN normal después de un LEFT vuelve a quitar filas.
- (+) va en todas las condiciones de la tabla opcional; nunca en los dos lados, en OR o IN, ni mezclado con JOIN ... ON.

- Ejecutar el archivo completo con F5. Solo pueden fallar los ejercicios PREDICE.