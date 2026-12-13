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

-- =============================================================
-- DÍA 2 (12 dic): WHERE completo
-- =============================================================

-- ---------- A. Comparación ----------

-- W01. Empleados del departamento 50.
--      Esperado: 45 filas.
select *
from employees
where department_id = 50;

-- W02. last_name y salary de quienes ganan más de 12000.
--      Esperado: 8 filas.
select last_name, salary 
from employees
where salary > 12000;

-- W03. Quienes ganan 2500 o menos.
--      Esperado: 11 filas (6 ganan exactamente 2500).
select last_name, salary
from employees
where salary <= 2500;

-- W04. Empleados de apellido King. Repite con 'KING'.
--      Esperado: 2 filas y 0 filas.
select last_name
from employees
where last_name like 'King';

select last_name
from employees
where last_name like 'KING';

-- W05. Empleados que NO son SA_REP. Hazlo con <>, después con != y con ^=.
--      Esperado: 77 filas las tres veces.
select last_name
from employees
where job_id <> 'SA_REP';

select last_name
from employees
where job_id != 'SA_REP';

select last_name
from employees
where job_id ^= 'SA_REP';

-- W06. Apellidos mayores que 'W'.
--      Esperado: 4 filas (Weiss, Walsh, Whalen, Zlotkey).
select last_name
from employees
where last_name > 'W';

-- W07. Contratados antes del 1 de enero de 2003 (usa DATE '…').
--      Esperado: 8 filas.
select last_name, hire_date
from employees
where hire_date < date '2003-1-1';

-- W08. Contratados desde el 1 de enero de 2008 en adelante.
--      Esperado: 11 filas.
select last_name, hire_date
from employees
where hire_date >= date '2008-1-1';

-- W09. PREDICE y luego ejecuta:
--      SELECT last_name, salary*12 anual FROM employees WHERE anual > 200000;
--      Después escribe la versión que funciona.
--      Esperado: ORA-00904; corregida = 3 filas.

--Predicción: SELECT last_name, salary*12 anual FROM employees WHERE anual > 200000;
--ORA-00904: "ANUAL": invalid identifier (WHERE se evalúa antes que SELECT)
select last_name, salary * 12 as anual
from employees 
where salary * 12 > 200000;

-- ---------- B. BETWEEN ----------

-- W10. Salario entre 10000 y 12000.
--      Esperado: 11 filas.
select last_name, salary
from employees
where salary between 10000 and 12000;

-- W11. La misma consulta con los valores al revés (12000 y 10000).
--      Esperado: 0 filas, sin error.
select last_name, salary 
from employees
where salary between 12000 and 10000;

-- W12. Contratados durante 2005.
--      Esperado: 29 filas.
select last_name, hire_date
from employees
where hire_date between date '2005-01-01' and date '2005-12-31';

-- W13. Salario entre 2500 y 3500, y después NOT BETWEEN.
--      Esperado: 33 filas y 74 filas.
select last_name, salary
from employees
where salary not between 2500 and 3500;

select last_name, salary
from employees
where salary between 2500 and 3500;

-- W14. Apellidos BETWEEN 'A' AND 'C'. Revisa si aparece algún apellido con C.
--      Esperado: 13 filas (4 con A, 9 con B, ninguno con C).
select last_name 
from employees
where last_name between 'A' and 'C';

-- ---------- C. IN ----------

-- W15. Empleados de los departamentos 10, 20 y 110.
--      Esperado: 5 filas.
select last_name, department_id
from employees
where department_id in (10,20,110);

-- W16. Empleados cuyo jefe es 100, 101 o 201.
--      Esperado: 20 filas.
select last_name, manager_id
from employees
where manager_id in (100,101,201);

-- W17. job_id IN ('AD_PRES', 'AD_VP', 'ad_vp').
--      Esperado: 3 filas (¿qué pasó con 'ad_vp'?).
select last_name, job_id
from employees
where job_id in ('AD_PRES', 'AD_VP', 'ad_vp');

--R/'ad_vp' no coincide con 'AD_VP' porque los datos distinguen mayúsculas.
--IN equivale a OR: en cada fila basta que un valor coincida.
--'ad_vp' no coincide con ninguna fila, pero no estorba a los demás.

-- W18. Empleados que NO están en los departamentos 10 ni 20.
--      Esperado: 103 filas (¿por qué no 104?).
select last_name, department_id
from employees
where department_id not in (10,20);
--R/NOT IN (10, 20) equivale a department_id <> 10 AND department_id <> 20.
--Grant tiene department_id NULL: UNKNOWN AND UNKNOWN = UNKNOWN, no sale.
--107 - 1 (depto 10) - 2 (depto 20) - 1 (Grant) = 103.

-- W19. PREDICE: department_id NOT IN (10, 20, NULL).
--      Esperado: 0 filas.
select department_id
from employees
where department_id not in (10,20,null);

-- ---------- D. LIKE ----------

-- W20. Apellidos que empiezan con K.
--      Esperado: 6 filas.
select last_name 
from employees
where last_name like 'K%';

-- W21. Nombres (first_name) que empiezan con S.
--      Esperado: 13 filas.
select first_name 
from employees
where first_name like 'S%';

-- W22. Apellidos cuya segunda letra es o.
--      Esperado: 12 filas.
select last_name
from employees
where last_name like '_o%';

-- W23. Apellidos de exactamente 4 letras que empiezan con K.
--      Esperado: 3 filas (King, King, Khoo).
select last_name
from employees
where last_name like 'K___';

-- W24. job_id que contienen el texto literal "_M" (usa ESCAPE).
--      Esperado: 14 filas.
select job_id
from employees
where job_id like '%\_M%' escape '\';

-- W25. Compara: last_name LIKE '%_%'  vs  last_name LIKE '%\_%' ESCAPE '\'
--      Esperado: 107 filas y 0 filas.
select last_name 
from employees
where last_name like '%_%';

select last_name 
from employees
where last_name like '%\_%' escape '\'
--R/ En LIKE, _ es comodín de UN carácter cualquiera, no un guion bajo.
--'%_%' significa "al menos 1 carácter": todos cumplen, 107 filas.
-- Con ESCAPE, \_ es un guion bajo literal: nadie lo tiene, 0 filas.

-- ---------- E. NULL ----------

-- W26. Empleados sin comisión y después con comisión.
--      Esperado: 72 y 35 filas.
select commission_pct 
from employees
where commission_pct is null;

select commission_pct 
from employees
where commission_pct is not null;

-- W27. Empleado sin jefe y empleado sin departamento.
--      Esperado: King y Grant (1 fila cada consulta).
select last_name, manager_id
from employees
where manager_id is null ;

select last_name, department_id
from employees
where department_id is null;

-- W28. PREDICE: WHERE commission_pct = NULL
--      Esperado: 0 filas, sin error.
select last_name ,commission_pct
from employees
where commission_pct = null;

-- W29. Departamentos (DEPARTMENTS) sin manager.
--      Esperado: 16 filas.
select department_id, manager_id
from departments
where manager_id is null;

-- W30. Ubicaciones (LOCATIONS) sin state_province.
--      Esperado: 6 filas.
select state_province
from locations
where state_province is null;

-- ---------- F. AND, OR, NOT ----------

-- W31. Empleados del depto 80 que ganan más de 10000.
--      Esperado: 8 filas.
 select last_name, salary, department_id
 from employees
 where department_id = 80 and salary > 10000;

-- W32. Sin paréntesis:  job_id = 'SA_REP' OR job_id = 'AD_PRES' AND salary > 15000
--      Con paréntesis:  (job_id = 'SA_REP' OR job_id = 'AD_PRES') AND salary > 15000
--      Esperado: 31 filas y 1 fila. Explica la diferencia en un comentario.
select job_id, salary
from employees
where job_id = 'SA_REP' OR job_id = 'AD_PRES' AND salary > 15000;

select job_id, salary
from employees
where (job_id = 'SA_REP' OR job_id = 'AD_PRES') AND salary > 15000
-- Basicamente es por el orden de las operaciones en Oracle, lo que pasa es que
--primero se hace el AND y por ultimo el OR eso afecta el orden de las operaciones
-- Pero con el parentesis ese orden se respeta, Orden (NOT, AND, OR).

-- W33. Empleados cuyo puesto NO es IT_PROG, ST_CLERK ni SA_REP.
--      Esperado: 52 filas.
select  job_id
from employees
where job_id not in ('IT_PROG', 'ST_CLERK', 'SA_REP');

-- W34. commission_pct > .2 OR salary > 20000
--      Esperado: 18 filas. ¿Aparece King? ¿Por qué, si no tiene comisión?
select last_name ,commission_pct, salary
from employees
where commission_pct > .2 OR salary > 20000;

--King: commission_pct > .2 da UNKNOWN (NULL), salary > 20000 da TRUE.
--UNKNOWN OR TRUE = TRUE, así que sale.\

-- W35. Depto 80 y commission_pct de .3 o más.
--      Esperado: 11 filas.
select department_id, commission_pct
from employees
where department_id = 80 and commission_pct >= .3;