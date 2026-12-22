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
select
    count(*),
    count(commission_pct),
    count(department_id),
    count(distinct department_id)
from employees;

-- A02. SUM, AVG (redondeado a 2), MAX y MIN de salary.
--      Mi predicción:
--      Esperado: 691416 | 6461.68 | 24000 | 2100
select sum(salary),
       round(avg(salary),2),
       max(salary),
       min(salary)
from employees;

-- A03. MIN y MAX de hire_date, y MIN y MAX de last_name.
--      Mi predicción:
--      Esperado: 13-JAN-01 | 21-APR-08 | Abel | Zlotkey
select
    min(hire_date),
    max(hire_date),
    min(last_name),
    max(last_name)
from employees;

-- A04. AVG(commission_pct) y AVG(NVL(commission_pct, 0)), ambos redondeados a 2.
--      Mi predicción:
--      Esperado: .22 | .07. Explica la diferencia.
select round(avg(commission_pct), 2),
       round(avg(NVL(commission_pct, 0)),2)
from employees;
--R/NVL reemplaza los NULL por ceros haciendo que se cuente todas las filas y no
--solo 35.

-- A05. SUM(commission_pct).
--      Mi predicción:
--      Esperado: 7.8
select sum(commission_pct)
from employees;

-- A06. PREDICE: SELECT department_id, COUNT(*) FROM employees;
--      Mi predicción:
--      Esperado: falla (ORA-00937). Explica por qué.
select department_id, count(*)
from employees;

--R/ Falla porque department_id no está dentro de una función de grupo ni en un
--   GROUP BY. COUNT(*) da un solo valor y department_id tiene 107.

--Solucion
select department_id, count(*)
from employees
group by department_id;

-- A07. COUNT(*), SUM(salary) y MAX(salary) de los empleados del depto 999.
--      Mi predicción:
--      Esperado: 1 fila: 0 | NULL | NULL
select
    count(*),
    sum(salary),
    max(salary)
from employees
where department_id = 999;

-- ---------- B. GROUP BY ----------

-- A08. Cuántos empleados hay por departamento, ordenado por department_id.
--      Mi predicción:
--      Esperado: 12 filas; depto 50 = 45; la fila NULL = 1
select department_id, count(*)
from employees
group by department_id
order by department_id;
--R/12

-- A09. Salario promedio (redondeado a 2) por departamento, de mayor a menor.
--      Mi predicción:
--      Esperado: primera fila 90 = 19333.33; última 30 = 4150
select department_id, round(avg(salary), 2) as promedio
from employees
group by department_id
order by promedio desc;

-- A10. Cuántos empleados hay por cada combinación de department_id y job_id.
--      Mi predicción:
--      Esperado: 20 filas
select department_id, job_id, count(*)
from employees
group by department_id, job_id
order by department_id, job_id;

-- A11. PREDICE: department_id, job_id, COUNT(*) con GROUP BY department_id.
--      Mi predicción:
--      Esperado: falla (ORA-00979)
select department_id, job_id, count(*)
from employees
group by department_id;

--Solucion
select department_id, job_id, count(*)
from employees
group by department_id, job_id;

-- A12. COUNT(*) agrupado por department_id SIN mostrar department_id.
--      Mi predicción:
--      Esperado: 12 filas, sin error
select count(*)
from employees
group by department_id;

-- ---------- C. HAVING ----------

-- A13. Departamentos con salario promedio mayor a 8000.
--      Mi predicción:
--      Esperado: 6 filas (20, 70, 80, 90, 100, 110)
select department_id, avg(salary)
from employees
group by department_id
having avg(salary) > 8000;

-- A14. PREDICE: la misma consulta, pero con AVG(salary) > 8000 en el WHERE.
--      Mi predicción:
--      Esperado: falla (ORA-00934)
select department_id, avg(salary)
from employees
where avg(salary) > 8000
group by department_id;

--Solucion 
select department_id, avg(salary)
from employees
group by department_id
having avg(salary) > 8000;

-- A15. Departamentos con más de 5 empleados.
--      Mi predicción:
--      Esperado: 4 filas (30, 50, 80, 100)
select department_id, count(*) as total
from employees
group by department_id
having count(*) > 5
order by department_id;

-- A16. Puestos (job_id) con más de 10 empleados.
--      Mi predicción:
--      Esperado: 3 filas (ST_CLERK 20, SA_REP 30, SH_CLERK 20)
select job_id, count(*) as total
from employees
group by job_id
having count(*) > 10
order by job_id;

-- A17. El ejemplo clásico: job_id y SUM(salary) con alias total, sin los puestos
--      que contienen 'REP', solo grupos con suma mayor a 13000, ordenado por total.
--      Mi predicción:
--      Esperado: 9 filas; primera PU_CLERK 13900; última SH_CLERK 64300
select job_id, sum(salary) as total
from employees
where job_id not like '%REP%'
group by job_id
having sum(salary) > 13000
order by total;

-- A18. COUNT(*) de toda la tabla con HAVING COUNT(*) > 100, y después con > 200.
--      Mi predicción:
--      Esperado: 107 | 0 filas
select count(*)
from employees
having count(*) > 100;

select count(*)
from employees
having count(*) > 200;

-- ---------- D. Anidadas y alias ----------

-- A19. El promedio de salario más alto entre los departamentos
--      (MAX de AVG, redondeado a 2).
--      Mi predicción:
--      Esperado: 19333.33
select round(max(AVG(salary)), 2)
from employees
group by department_id;

-- A20. PREDICE: department_id, MAX(AVG(salary)) con GROUP BY department_id.
--      Mi predicción:
--      Esperado: falla. Explica por qué.
select department_id, max(avg(salary))
from employees
group by department_id;

--R/ Falla porque se esta intentando mostrar otra columna aparte de las funciones
--anidadas.

-- A21. PREDICE [23ai]: department_id AS dept, COUNT(*) ... GROUP BY dept.
--      Después: el departamento con más empleados, usando el alias total
--      en ORDER BY y FETCH FIRST 1 ROW ONLY.
--      Mi predicción:
--      Esperado: falla en XE | 50 con 45

select department_id as dept, 
count(*) as total
from employees
group by dept;

--Falla porque en versiones anteriores de 23ia no se permite el alias de una 
--columna del select en el group by.

select department_id as dept, 
count(*) as total
from employees
group by department_id;

select department_id, count(*) as total
from employees
group by department_id
order by total desc
fetch first 1 row only;

-- =============================================================
-- DÍA 2: Joins 1 (ON, USING, NATURAL JOIN, self join)
-- =============================================================

-- ---------- E. ON y alias ----------

-- J01. last_name y department_name con JOIN ... ON.
--      Mi predicción:
--      Esperado: 106 filas. ¿Quién falta y por qué?
select e.last_name, d.department_name
from employees e 
join departments d on e.department_id = d.department_id;
--R/ Esto pasa porque inner join necesita encontrar coincidencias en ambas tablas
-- pero grant tiene el department_id es null.

-- J02. Lo mismo con USING (department_id).
--      Mi predicción:
--      Esperado: 106 filas
select last_name, department_name
from employees
join departments using(department_id);

-- J03. Lo mismo con NATURAL JOIN.
--      Mi predicción:
--      Esperado: 32 filas
select last_name, department_name
from employees
natural join departments;

-- J04. Explica: ¿por qué J03 da 32 y no 106? Comprueba con USING (department_id, manager_id).
--      Mi predicción:
--      Esperado: 32 filas
select last_name, department_name
from employees
join departments using(department_id, manager_id);
--R/ NATURAL JOIN compara TODAS las columnas con el mismo nombre: department_id
--   y manager_id. Solo salen los 32 empleados cuyo jefe es el mismo que el
--   gerente de su departamento. USING (department_id, manager_id) hace lo mismo.

-- J05. PREDICE: SELECT department_id, department_name con ON, SIN prefijo en department_id.
--      Mi predicción:
--      Esperado: falla (ORA-00918)
select department_id, department_name
from employees e
join departments d on e.department_id = d.department_id;

-- J06. PREDICE: SELECT e.department_id, d.department_name con USING (department_id).
--      Mi predicción:
--      Esperado: falla (ORA-25154)
select e.department_id, d.department_name
from employees e
join departments d using (department_id);
--R/ cuando utilizas USING, la columna compartida se convierte en una columna 
--comun de la union

--Lo correcto es quitar los prefijos que estan en el select.
select department_id, d.department_name
from employees e
join departments d using (department_id);

-- J07. PREDICE: FROM employees e JOIN departments d ON ...,
--      pero en el SELECT escribes employees.last_name.
--      Mi predicción:
--      Esperado: falla (ORA-00904)
select employees.last_name
from employees e
join departments d on e.department_id = d.department_id;

-- ---------- F. Varias tablas ----------

-- J08. last_name, department_name y city (employees, departments, locations).
--      Mi predicción:
--      Esperado: 106 filas
select e.last_name, d.department_name, l.city
from employees e 
join departments d on e.department_id = d.department_id
join locations l on d.location_id = l.location_id;

-- J09. department_name, city y country_name (departments, locations, countries).
--      Mi predicción:
--      Esperado: 27 filas
select d.department_name, l.city, c.country_name
from departments d
join locations l on d.location_id = l.location_id
join countries  c on l.country_id = c.country_id;

-- J10. Cuántos empleados hay por ciudad, de mayor a menor.
--      Mi predicción:
--      Esperado: 7 filas; South San Francisco 45 primero; la suma da 106
select l.city, count(e.employee_id) as cantidad
from employees e
join departments d on e.department_id = d.department_id
join locations l on d.location_id = l.location_id
group by l.city
order by cantidad desc;

-- J11. Empleados de Zlotkey (manager_id = 149) con su department_name.
--      La condición del jefe va en el ON con AND.
--      Mi predicción:
--      Esperado: 5 filas. ¿Por qué no 6?
select e.last_name, d.department_name
from employees e
join departments d on e.department_id = d.department_id
and e.manager_id = 149;
--R/ Zlotkey tiene 6 subordinados, pero Grant tiene department_id NULL y el
--   INNER JOIN no le encuentra pareja en DEPARTMENTS.

-- J12. La misma consulta de J11, pero con la condición del jefe en el WHERE.
--      Mi predicción:
--      Esperado: 5 filas (en INNER JOIN, ON y WHERE dan lo mismo)
select e.last_name, d.department_name
from employees e
join departments d on e.department_id = d.department_id
where e.manager_id = 149;

-- ---------- G. Self join ----------

-- J13. Cada empleado con el apellido de su jefe (alias empleado y jefe).
--      Mi predicción:
--      Esperado: 106 filas. ¿Quién falta?
select e.last_name as empleado,
       m.last_name as jefe
from employees e
join employees m on e.manager_id = m.employee_id;
--R/ Falta King: su manager_id es NULL y no coincide con ningun employee_id.

-- J14. "X trabaja para Y" para los subordinados directos de King (employee_id 100).
--      Mi predicción:
--      Esperado: 14 filas
select e.last_name || ' trabaja para ' || m.last_name as relacion
from employees e
join employees m
    on e.manager_id = m.employee_id
where m.employee_id = 100;

-- J15. Jefes con más de 5 subordinados directos: apellido del jefe y cantidad.
--      Agrupa por m.employee_id, m.last_name. Ordena por cantidad descendente.
--      Mi predicción:
--      Esperado: 11 filas; King 14 primero
select m.employee_id, m.last_name, count(e.employee_id) as subordinados
from employees e
join employees m on e.manager_id = m.employee_id
group by m.employee_id, m.last_name
having count(e.employee_id) > 5
order by subordinados desc;

-- ---------- H. Joins con grupos y otras tablas ----------

-- J16. department_name y cantidad de empleados, de mayor a menor,
--      FETCH FIRST 3 ROWS WITH TIES.
--      Mi predicción:
--      Esperado: 4 filas: Shipping 45, Sales 34, y Purchasing y Finance con 6
select d.department_name, count(e.employee_id) as cantidad
from departments d
join employees e on d.department_id = e.department_id
group by d.department_name
order by cantidad desc
fetch first 3 rows with ties;


-- J17. Cantidad de países por región (countries y regions, con USING).
--      Mi predicción:
--      Esperado: 4 filas: Europe 8, Americas 5, Asia 6, Middle East and Africa 6
select r.region_name, count(c.country_id) as cantidad
from countries c
join regions r using (region_id)
group by r.region_name
order by cantidad desc;

-- J18. employees NATURAL JOIN job_history: employee_id, last_name y job_id.
--      Mi predicción:
--      Esperado: 1 fila (176 Taylor). Explica qué columnas compara.
select employee_id, last_name, job_id
from employees
natural join job_history;
--R/ Compara las 3 columnas comunes: employee_id, job_id y department_id.
--   Solo Taylor (176) tiene hoy el mismo puesto (SA_REP) y depto (80) que en
--   una fila de su historial.

-- J19. PREDICE: SELECT e.department_id, last_name FROM employees e NATURAL JOIN departments d;
--      Mi predicción:
--      Esperado: falla (ORA-25155)
select e.department_id, last_name
from employees e
natural join departments d;
--R/ porque department_id es una columna comun utiliza automaticamente por 
--Natural join

-- J20. PREDICE: SELECT last_name, department_name FROM employees JOIN departments;
--      Mi predicción:
--      Esperado: falla (falta ON o USING)
select last_name, department_name
from employees
join departments;

-- Correccion seria
select e.last_name, d.department_name
from employees e
join departments d on e.department_id = d.department_id;

--Otra posible solucion mas facil de implementar
select last_name, department_name
from employees
join departments using (department_id);