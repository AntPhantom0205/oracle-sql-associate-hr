-- =============================================================
-- 03_grupos_joins.sql  |  Semana 3: funciones de grupo y joins
-- Esquema: HR (Oracle XE, XEPDB1)  |  Examen: 1Z0-071
-- Regla: escribir la predicción ANTES de ejecutar.
-- =============================================================

ALTER SESSION SET NLS_DATE_LANGUAGE = 'AMERICAN';
ALTER SESSION SET NLS_DATE_FORMAT   = 'DD-MON-RR';

-- =============================================================
-- DÍA 1: Funciones de grupo, GROUP BY y HAVING
-- =============================================================

-- ---------- A. Funciones de grupo y NULL ----------

-- A01. COUNT(*), COUNT(commission_pct), COUNT(department_id),
--      COUNT(DISTINCT department_id).
--      Mi predicción:
--      Esperado: 107 | 35 | 106 | 11


-- A02. SUM, AVG (redondeado a 2), MAX y MIN de salary.
--      Mi predicción:
--      Esperado: 691416 | 6461.68 | 24000 | 2100


-- A03. MIN y MAX de hire_date, y MIN y MAX de last_name.
--      Mi predicción:
--      Esperado: 13-JAN-01 | 21-APR-08 | Abel | Zlotkey


-- A04. AVG(commission_pct) y AVG(NVL(commission_pct, 0)), ambos redondeados a 2.
--      Mi predicción:
--      Esperado: .22 | .07. Explica la diferencia.


-- A05. SUM(commission_pct).
--      Mi predicción:
--      Esperado: 7.8


-- A06. PREDICE: SELECT department_id, COUNT(*) FROM employees;
--      Mi predicción:
--      Esperado: falla (ORA-00937). Explica por qué.


-- A07. COUNT(*), SUM(salary) y MAX(salary) de los empleados del depto 999.
--      Mi predicción:
--      Esperado: 1 fila: 0 | NULL | NULL


-- ---------- B. GROUP BY ----------

-- A08. Cuántos empleados hay por departamento, ordenado por department_id.
--      Mi predicción:
--      Esperado: 12 filas; depto 50 = 45; la fila NULL = 1


-- A09. Salario promedio (redondeado a 2) por departamento, de mayor a menor.
--      Mi predicción:
--      Esperado: primera fila 90 = 19333.33; última 30 = 4150


-- A10. Cuántos empleados hay por cada combinación de department_id y job_id.
--      Mi predicción:
--      Esperado: 20 filas


-- A11. PREDICE: department_id, job_id, COUNT(*) con GROUP BY department_id.
--      Mi predicción:
--      Esperado: falla (ORA-00979)


-- A12. COUNT(*) agrupado por department_id SIN mostrar department_id.
--      Mi predicción:
--      Esperado: 12 filas, sin error


-- ---------- C. HAVING ----------

-- A13. Departamentos con salario promedio mayor a 8000.
--      Mi predicción:
--      Esperado: 6 filas (20, 70, 80, 90, 100, 110)


-- A14. PREDICE: la misma consulta, pero con AVG(salary) > 8000 en el WHERE.
--      Mi predicción:
--      Esperado: falla (ORA-00934)


-- A15. Departamentos con más de 5 empleados.
--      Mi predicción:
--      Esperado: 4 filas (30, 50, 80, 100)


-- A16. Puestos (job_id) con más de 10 empleados.
--      Mi predicción:
--      Esperado: 3 filas (ST_CLERK 20, SA_REP 30, SH_CLERK 20)


-- A17. El ejemplo clásico: job_id y SUM(salary) con alias total, sin los puestos
--      que contienen 'REP', solo grupos con suma mayor a 13000, ordenado por total.
--      Mi predicción:
--      Esperado: 9 filas; primera PU_CLERK 13900; última SH_CLERK 64300


-- A18. COUNT(*) de toda la tabla con HAVING COUNT(*) > 100, y después con > 200.
--      Mi predicción:
--      Esperado: 107 | 0 filas


-- ---------- D. Anidadas y alias ----------

-- A19. El promedio de salario más alto entre los departamentos
--      (MAX de AVG, redondeado a 2).
--      Mi predicción:
--      Esperado: 19333.33


-- A20. PREDICE: department_id, MAX(AVG(salary)) con GROUP BY department_id.
--      Mi predicción:
--      Esperado: falla. Explica por qué.


-- A21. PREDICE [23ai]: department_id AS dept, COUNT(*) ... GROUP BY dept.
--      Después: el departamento con más empleados, usando el alias total
--      en ORDER BY y FETCH FIRST 1 ROW ONLY.
--      Mi predicción:
--      Esperado: falla en XE | 50 con 45