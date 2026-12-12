-- 01_select.sql  |  Semana 1: SELECT y fundamentos
-- Esquema: HR (Oracle XE, XEPDB1)  |  Examen: 1Z0-071

-- DÍA 1 (10 dic): SELECT completo
-- ---------- A. Estructura y proyección ----------

-- E01. Muestra la estructura de EMPLOYEES.
--      Esperado: 11 columnas; 5 con NOT NULL (EMPLOYEE_ID, LAST_NAME,
--      EMAIL, HIRE_DATE, JOB_ID). Ojo: FIRST_NAME admite NULL aunque
--      el comentario de la tabla diga lo contrario.
desc employees;

-- E02. Todas las columnas de JOBS.
--      Esperado: 19 filas, 4 columnas.
select * 
from jobs;


-- E03. Estructura y contenido de DUAL.
--      Esperado: 1 columna DUMMY VARCHAR2(1); 1 fila con valor 'X'.
desc dual;
select * from dual;

-- E04. department_id, department_name y location_id de DEPARTMENTS.
--      Esperado: 27 filas.
select department_id, department_name, location_id
from departments;
-- ---------- B. Aritmética y precedencia ----------

-- E05. last_name, salary y salary + 300.
--      Esperado: 107 filas; King = 24300.
select last_name, salary, salary + 300
from employees;

-- E06. last_name, 12*salary+100 y 12*(salary+100).
--      Esperado: King = 288100 y 289200.
select last_name, 12 * salary + 100, 12* (salary + 100)
from employees;

-- E07. Desde DUAL: 10 + 5 * 2 - 4 / 2  y  (10 + 5) * (2 - 4) / 2
--      Esperado: 18 y -15.
select 10 + 5 * 2 - 4 / 2 as a,
       (10 + 5) * (2 - 4) / 2 as b
from dual;

-- E08. last_name y salary*12*commission_pct con alias "Comisión anual".
--      Esperado: 107 filas; 72 NULL; Russell = 67200; Zlotkey = 25200.
select last_name, salary * 12 * commission_pct as "Comisión anual"
from employees;

-- E09. last_name y el pago mensual total: salary + salary*commission_pct.
--      Esperado: Grant (178) = 8050; King = NULL (¿por qué?).
select last_name, salary + salary * commission_pct as "Pago mensual total"
from employees;
--R/ Da NULL porque NULL * Number = NULL, Number * 0 = 0, Null * 0 = Null
-- En una operación el simple hecho de tener un Null el resultado será Null

-- ---------- C. Aritmética con fechas ----------

-- E10. last_name, hire_date y hire_date + 90 con alias "Fin de prueba".
--      Esperado: King 17/06/2003 -> 15/09/2003 (el formato que veas
--      depende de la configuración NLS; la fecha es la misma).
select  last_name, hire_date, hire_date + 90 as "Fin de prueba"
from employees;

-- E11. last_name y SYSDATE - hire_date con alias "Días trabajados".
--      Esperado: número con decimales; King ≈ 8577 el 10 de diciembre de 2026.
select last_name, sysdate - hire_date as "Dias trabajados"
from employees;

-- E12. Lo mismo, pero en semanas.
--      Esperado: King ≈ 1225.
select last_name, (sysdate - hire_date) / 7 as "Semanas trabajados"
from employees;

-- E13. PREDICE antes de ejecutar: SELECT hire_date + hire_date FROM employees;
--      Esperado: ORA-00975: date + date not allowed.
select hire_date + hire_date 
from employees;

-- ---------- D. Alias ----------

-- E14. employee_id con alias id (con AS), last_name con alias Apellido (sin AS)
--      y salary*12 con alias "Salario Anual".
--      Esperado: encabezados ID, APELLIDO, Salario Anual.
select employee_id as id, last_name Apellido, salary * 12 as "Salario Anual"
from employees;

-- E15. Encuentra y corrige los 3 errores, sin ejecutar primero:
--      SELECT employee_id, last_name
--             sal x 12 ANNUAL SALARY
--      FROM   employees;
--      Esperado (ya corregida): 107 filas; King = 288000.
--      Pista: la columna del salario se llama salary, no sal.
select employee_id, last_name, salary * 12 as "Salario Anual"
from employees;
--Errores 
--   1) Falta la coma despues de last_name
--   2) x no es un operador: se multiplica con *
--   3) ANNUAL SALARY es un alias con espacio sin comillas dobles
--   (ademas, la columna se llama salary, no sal)
-- ---------- E. Literales y concatenación ----------

-- E16. Una columna "Detalle" con el formato: King trabaja como AD_PRES
--      Esperado: 107 filas.
select last_name || ' trabaja como ' || job_id as "Detalle"
from employees;

-- E17. Una sola columna THE_OUTPUT con employee_id, first_name, last_name,
--      email, phone_number y job_id separados por comas.
--      Esperado: 100,Steven,King,SKING,515.123.4567,AD_PRES
select employee_id || ',' || first_name || ',' || last_name || ',' || email ||
','|| phone_number || ',' || job_id as The_Output
from employees;

-- E18. Con el operador q: department_name seguido de
--      " Department's Manager Id: " y el manager_id.
--      Esperado: 27 filas; 'Administration Department's Manager Id: 200';
--      Treasury termina en 'Manager Id: ' (¿qué pasó con el NULL?).
select department_name  || q'[Department's Manager ID:]' || manager_id as "Departamento"
from departments;
-- R/ El NULL desaparece porque || ignora el NULL (a diferencia de + - * /,
--    que devuelven NULL). Treasury queda: 'Treasury Department's Manager Id: '

-- E19. Desde DUAL, el texto O'Connell, primero con apóstrofo doble
--      y luego con el operador q usando { }.
--      Esperado: O'Connell en ambos casos.
select 'O''Connell' as forma1,
       q'{O'Connell}' as forma2
from dual;

-- ---------- F. DISTINCT ----------

-- E20. Puestos distintos en EMPLOYEES, primero con DISTINCT y luego con UNIQUE.
--      Esperado: 19 filas en ambos.
select distinct job_id
from employees;
select unique job_id
from employees;

-- E21. Departamentos distintos en EMPLOYEES.
--      Esperado: 12 filas (una NULL).
select distinct department_id 
from employees;

-- E22. Combinaciones distintas de department_id y job_id en EMPLOYEES.
--      Esperado: 20 filas.
select distinct department_id, job_id
from employees;

-- E23. Jefes distintos (manager_id) en EMPLOYEES.
--      Esperado: 19 filas (18 jefes + NULL).
select distinct manager_id
from employees;

-- E24. Ubicaciones distintas en DEPARTMENTS.
--      Esperado: 7 filas.
select distinct location_id
from departments;

-- E25. Países distintos en LOCATIONS y regiones distintas en COUNTRIES.
--      Esperado: 14 filas y 4 filas.

--Pensaba que era en una sola consulta
select distinct l.country_id, c.region_id
from locations l, countries c;

select distinct country_id
from locations;

select distinct region_id
from countries;

-- E26. PREDICE: SELECT DISTINCT job_id, salary * 0 FROM employees;
--      Esperado: 19 filas (¿por qué no 107?).
select distinct job_id, salary * 0
from employees;
--R/ Eso porque solo existe 19 Job_id porque salary * 0 siempre sera 0 por eso 
-- en este caso el importante es la columna Job_id

-- E27. Porcentajes de comisión distintos en EMPLOYEES.
--      Esperado: 8 filas (7 valores + NULL).
select distinct commission_pct
from employees;