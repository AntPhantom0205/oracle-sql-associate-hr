-- =============================================================
-- repaso_errores.sql  |  Repaso de mis errores (semanas 1 y 2)
-- Esquema: HR (Oracle XE, XEPDB1)  |  Examen: 1Z0-071
-- Regla: escribir la predicción ANTES de ejecutar.
-- =============================================================

ALTER SESSION SET NLS_DATE_LANGUAGE = 'AMERICAN';
ALTER SESSION SET NLS_DATE_FORMAT   = 'DD-MON-RR';

-- ---------- Familia 1: NULL en los datos ----------

-- R01. commission_pct = NULL y después commission_pct IS NULL.
--      Mi predicción:
--      Esperado: 0 filas sin error | 72
select *
from employees
where commission_pct = null;

select *
from employees 
where commission_pct is null;
-- R02. DISTINCT department_id y DISTINCT manager_id.
--      Mi predicción:
--      Esperado: 12 | 19 (cada uno incluye una fila NULL)
select distinct department_id
from employees;

select distinct manager_id
from employees;
-- R03. Empleados con department_id <> 50.
--      Mi predicción:
--      Esperado: 61 (¿por qué no 62?)
select count(*)
from employees
where department_id <> 50;
--R/ Grant tiene department_id NULL. NULL <> 50 da UNKNOWN, así que no sale.

-- R04. Empleados con department_id NOT IN (50, 80).
--      Mi predicción:
--      Esperado: 27
select count(*)
from employees
where department_id not in (50,80);

-- R05. commission_pct > .3 OR salary > 15000.
--      Mi predicción:
--      Esperado: 7
select count(*)
from employees
where commission_pct > 0.3
or salary > 15000;

-- R06. NOT (commission_pct > .3).
--      Mi predicción:
--      Esperado: 31 (¿por qué no 103?)
select count(*)
from employees
where not (commission_pct > 0.3);
--No incluye los Null Not Unknownm = Unknown

-- R07. El empleado con mayor comisión: primero ORDER BY commission_pct DESC
--      FETCH FIRST 1 ROW ONLY, después con NULLS LAST.
--      Mi predicción:
--      Esperado: un empleado SIN comisión | Russell
select last_name, commission_pct
from employees
order by commission_pct desc
fetch first 1 row only;

select last_name, commission_pct
from employees
order by commission_pct desc nulls last
fetch first 1 row only;
-- R08. Cuántos dan 'Sin': con CASE commission_pct WHEN NULL… y con DECODE.
--      Mi predicción:
--      Esperado: 0 | 72
select count(*)
from employees
where case commission_pct
when null then 'Sin' else 'Con' end = 'Sin';

select count(*)
from employees
where decode(commission_pct, null, 'Sin', 'Con') = 'Sin';

-- ---------- Familia 2: orden de ejecución y alias ----------

-- R09. PREDICE: salary*12 AS anual ... WHERE anual > 150000.
--      Después corrígelo.
--      Mi predicción:
--      Esperado: falla | 6 filas
select salary * 12 as anual
from employees
where anual > 150000;

select salary * 12 as anual
from employees
where salary * 12 > 150000;

-- R10. salary*12 "Anual" ordenado por "Anual" DESC con FETCH FIRST 1 ROW ONLY.
--      Después ordena por Anual sin comillas.
--      Mi predicción:
--      Esperado: King 288000 | falla
select last_name, salary * 12 "Anual"
from employees 
order by "Anual" desc
fetch first 1 row only;

select last_name, salary * 12 "Anual"
from employees
order by Anual desc
fetch first 1 row only;

-- R11. PREDICE: DISTINCT job_id ORDER BY salary. Después ordena por job_id.
--      Mi predicción:
--      Esperado: falla | 19
select distinct job_id
from employees
order by salary;

select distinct job_id
from employees
order by job_id;

-- ---------- Familia 3: precedencia ----------

-- R12. job_id = 'SA_REP' OR job_id = 'IT_PROG' AND salary > 8000,
--      primero sin paréntesis y después con paréntesis en el OR.
--      Mi predicción:
--      Esperado: 31 | 16. Explica la diferencia.
select count(*)
from employees
where job_id = 'SA_REP'
or job_id = 'IT_PROG'
and salary > 8000;

select count(*)
from employees
where (job_id = 'SA_REP' or job_id = 'IT_PROG')
and salary > 8000;
--R/ Sin paréntesis: SA_REP OR (IT_PROG AND > 8000) → los 30 SA_REP + Hunold = 31.
--   Con paréntesis, el salario se exige a todos → 15 SA_REP + Hunold = 16.

-- ---------- Familias 5 y 6: fechas y números ----------

-- R13. Desde DUAL: DATE '2026-01-31' + 30, DATE '2028-03-01' - DATE '2028-02-01',
--      ADD_MONTHS(DATE '2026-02-28', 1).
--      Mi predicción:
--      Esperado: 02-MAR-26 | 29 | 31-MAR-26
select
    date '2026-01-31' + 30 as fecha1,
    date '2028-03-01' - date '2028-02-01' as dias,
    ADD_MONTHS(DATE '2026-02-28', 1) as fecha2
from dual;

-- R14. Desde DUAL: FLOOR(-0.5), CEIL(4.0001), CEIL(-3.7),
--      TRUNC(DATE '2026-09-30', 'YEAR'), ROUND(DATE '2026-06-16', 'MONTH').
--      Mi predicción:
--      Esperado: -1 | 5 | -3 | 01-JAN-26 | 01-JUL-26
select
    floor(-0.5) as resultado1,
    ceil(4.0001) as resultado2,
    ceil(-3.7) as resultado3,
    trunc(date '2026-09-30', 'YEAR') as resultado4,
    round(date '2026-06-16', 'MONTH') as resultado5
from dual;

-- ---------- Familia 7: conversión ----------

-- R15. Para el empleado 100: LENGTH de TO_CHAR(hire_date, 'Day') y de 'fmDay'.
--      Mi predicción:
--      Esperado: 9 | 7
select
    length(to_char(hire_date, 'Day')) as longitud1,
    length(to_char(hire_date, 'fmDay')) as longitud2
from employees
where employee_id = 100;

-- R16. Desde DUAL: TO_CHAR(0.75, '9.99'), TO_CHAR(0.75, '0.99'),
--      TO_CHAR(12.5, '9.99'), TO_CHAR(-25, '99PR').
--      Mi predicción:
--      Esperado: ' .75' | ' 0.75' | ##### | <25>
select
    to_char(0.75, '9.99') as resultado1,
    to_char(0.75, '0.99') as resultado2,
    to_char(12.5, '9.99') as resultado3,
    to_char(-25, '99PR') as resultado4
from dual;

-- R17. Desde DUAL, en consultas separadas: TO_NUMBER('2,500'),
--      TO_NUMBER('2,500', '9,999') y TO_NUMBER('$1,500', '$9,999') + 1.
--      Mi predicción:
--      Esperado: falla | 2500 | 1501
select to_number('2,500')
from dual;

select to_number('2,500', '9,999')
from dual;

select to_number('$1,500', '$9,999') + 1
from dual;

-- R18. Desde DUAL: el año de TO_DATE('01-FEB-49', 'DD-MON-RR') y de '01-FEB-50';
--      después TO_DATE('5-1-2026', 'fxDD-MM-YYYY').
--      Mi predicción:
--      Esperado: 2049 | 1950 | falla
select to_char(to_date('01-FEB-49', 'DD-MON-RR'), 'YYYY')
from dual;

select to_char(to_date('01-FEB-50', 'DD-MON-RR'),'YYYY')
from dual;

select to_date('5-1-2026', 'fxDD-MM-YYYY')
from dual;

-- R19. Desde DUAL: TO_DATE('18-12-2026 14:05', 'DD-MM-YYYY HH24:MI') mostrado
--      con 'HH:MI AM' y con 'HH24:MM'.
--      Mi predicción:
--      Esperado: 02:05 PM | 14:12
select to_char(to_date( '18-12-2026 14:05', 'DD-MM-YYYY HH24:MI'), 
'HH:MI AM') as formato1,  to_char(to_date('18-12-2026 14:05', 
'DD-MM-YYYY HH24:MI'),'HH24:MM') as formato2
from dual;

-- ---------- Familia 8: carácter ----------

-- R20. Desde DUAL: TRIM(LEADING 'K' FROM 'KKim'), LTRIM('KiKim', 'Ki');
--      después, en otra consulta, TRIM('Ki' FROM 'Kim').
--      Mi predicción:
--      Esperado: im | m | falla
select trim(leading 'K' from 'KKim')
from dual;

select ltrim('KiKim', 'Ki')
from dual;

select trim('Ki' from 'Kim')
from dual;
-- R21. Para el empleado 100: REPLACE(phone_number, '.', '-').
--      Desde DUAL: REPLACE('BANANA', 'AN', 'X').
--      Mi predicción:
--      Esperado: 515-123-4567 | BXXA
select replace(phone_number, '.', '-')
from employees
where employee_id = 100;

select replace('BANANA', 'AN', 'X')
from dual;

-- R22. UPPER(last_name) = 'KI' y después UPPER(last_name) LIKE 'KI%'.
--      Mi predicción:
--      Esperado: 0 | 2
select count(*)
from employees
where upper(last_name) = 'KI';

select count(*)
from employees
where upper(last_name) like 'KI%';
-- ---------- Familia 9: herramienta y lectura ----------

-- R23. SET VERIFY ON, busca un empleado con &emp_id (101), SET VERIFY OFF.
--      Después SET DEFINE OFF, SELECT 'R&D' FROM dual, SET DEFINE ON.
--      Mi predicción:
--      Esperado: muestra old/new y Kochhar | R&D sin preguntar
set verify on
select last_name
from employees
where employee_id = &emp_id;
set verify off

set define off
select 'R&D'
from dual;
set define on
-- R24. WHERE ROWNUM <= 3 ORDER BY salary DESC
--      contra ORDER BY salary DESC FETCH FIRST 3 ROWS ONLY.
--      Mi predicción:
--      Esperado: distintos; solo el segundo es King, Kochhar y De Haan
select last_name, salary
from employees
where rownum <= 3
order by salary desc;

select last_name, salary
from employees
order by salary desc
fetch first 3 rows only;

-- R25. salary > 12000 y salary >= 12000.
--      Mi predicción:
--      Esperado: 8 | 9 (¿quién es la diferencia?)
select count(*)
from employees
where salary > 12000;

select count(*)
from employees
where salary >= 12000;
-- La diferencia es Errazuriz, que gana exactamente 12000:
-- con > no entra (12000 > 12000 es FALSE); con >= sí entra.

-- R26. last_name y el literal 'OK' de los empleados del depto 90.
--      Mi predicción:
--      Esperado: 3 filas, cada una con OK
select
    last_name,
    'OK' as estado
from employees
where department_id = 90;