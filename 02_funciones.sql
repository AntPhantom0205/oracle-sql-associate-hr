-- =============================================================
-- 02_funciones.sql  |  Semana 2: funciones de una fila
-- Esquema: HR (Oracle XE, XEPDB1)  |  Examen: 1Z0-071
-- =============================================================

-- =============================================================
-- DÍA 1: Funciones de carácter
-- =============================================================

-- ---------- A. Mayúsculas y minúsculas ----------

-- C01. Para el empleado 100: UPPER(last_name), LOWER(email), INITCAP(job_id).
--      Esperado: KING | sking | Ad_Pres
select Upper(last_name), Lower (email), initcap(job_id)
from employees
where employee_id = 100;

-- C02. Busca 'higgins' (en minúsculas) sin importar cómo está guardado.
--      Esperado: 1 fila.
select last_name
from employees
where lower(last_name) = 'higgins';
-- C03. Busca 'KING' (en mayúsculas) sin importar cómo está guardado.
--      Esperado: 2 filas.
select last_name
from employees
where upper(last_name) = 'KING';

-- ---------- B. CONCAT ----------

-- C04. Para el empleado 100: CONCAT(first_name, last_name) y, anidando CONCAT,
--      el nombre completo con espacio.
--      Esperado: StevenKing | Steven King
select concat(first_name, last_name), concat(concat(first_name, ' '), last_name)
from employees
where employee_id = 100;

-- C05. PREDICE: CONCAT(first_name, ' ', last_name)
--      Esperado: ORA-00909.
select concat(first_name, ' ', last_name)
from employees;
--Error: Concat solo permite 2 argumentos.

-- ---------- C. LENGTH y SUBSTR ----------

-- C06. Apellidos con más de 9 caracteres.
--      Esperado: 4 filas (Mikkilineni, Colmenares, Philtanker, Livingston).
select last_name
from employees
where length(last_name) > 9;

-- C07. Apellidos de exactamente 4 caracteres.
--      Esperado: 13 filas. Compáralo con el ejercicio W23 (LIKE 'K___').
select last_name
from employees
where length(last_name) = 4;
--length(last_name) = 4 equivalente a Like '____';

-- C08. Prefijos distintos de job_id (las 2 primeras letras).
--      Esperado: 11 filas.
select distinct substr(job_id, 1, 2) as prefijo
from employees
order by prefijo;

-- C09. Para el empleado 101: las 3 primeras y las 3 últimas letras del apellido.
--      Esperado: Koc | har
select substr(last_name, 1, 3), substr(last_name, -3, 3)
from employees
where employee_id = 101;

-- C10. Para los empleados 100 y 101: la parte de job_id DESPUÉS del guion bajo,
--      usando SUBSTR + INSTR (no escribas la posición a mano).
--      Esperado: PRES | VP
select substr(job_id, instr(job_id, '_')+1)
from employees
where employee_id in (100,101);

-- ---------- D. INSTR ----------

-- C11. Para el empleado 101: posición de la primera 'h', de la segunda 'h'
--      y de la 'z' en su apellido.
--      Esperado: 4 | 5 | 0
select instr(last_name, 'h') || ' | ' || 
instr(last_name, 'h', 1, 2) || ' | ' ||
instr(last_name, 'z')
from employees
where employee_id = 101;

-- C12. Apellidos que contienen 'ss' sin importar mayúsculas (usa INSTR).
--      Esperado: 3 filas (Weiss, Russell, Bissot).
select last_name
from employees
where instr(lower(last_name), 'ss') > 0;
-- ---------- E. LPAD / RPAD ----------

-- C13. Para el empleado 100: salary rellenado a 10 con '*' por la izquierda,
--      y last_name rellenado a 12 con '.' por la derecha.
--      Esperado: *****24000 | King........
select lpad(salary, 10, '*') || ' | ' ||
       rpad(last_name, 12, '.')
from employees
where employee_id = 100;
-- C14. PREDICE: LPAD(last_name, 3) para el empleado 101.
--      Esperado: Koc
select LPAD(last_name, 3)
from employees
where employee_id = 101;
--R/ Largo = 3 | Esperado: Koc.

-- ---------- F. TRIM ----------

-- C15. a) TRIM('K' FROM last_name) para el empleado 101
--      b) Desde DUAL: quita los ceros de la izquierda de '000123'
--      c) Desde DUAL: quita los ceros de la derecha de '1230000'
--      Esperado: ochhar | 123 | 123
select trim('K' from last_name)
from employees
where employee_id = 101;

select Ltrim ('000123','0') || ' | ' || rtrim('1230000', '0')
from dual;

select trim(leading '0' from '000123') || ' | ' ||
       trim(trailing '0' from '1230000')
from dual;

-- C16. PREDICE: TRIM('Ko' FROM last_name) para el empleado 101.
--      Después haz lo mismo con LTRIM.
--      Esperado: ORA-30001 | chhar

select trim('Ko' from last_name)
from employees
where employee_id = 101;
 --Error: TRIM solo permite 1 caracter.
 
 select ltrim(last_name, 'Ko')
 from employees
 where employee_id = 101;
-- ---------- G. REPLACE ----------

-- C17. Para el empleado 100: el teléfono con '-' en lugar de '.',
--      y el job_id con espacio en lugar de '_'.
--      Esperado: 515-123-4567 | AD PRES
select replace(phone_number, '.', '-'),
       replace(job_id, '_', ' ')
from employees
where employee_id = 100;

-- C18. Para el empleado 101: el apellido sin ninguna letra 'a'.
--      Esperado: Kochhr
select replace(last_name, 'a')
from employees
where employee_id = 101;

-- ---------- H. NULL y anidadas ----------

-- C19. Desde DUAL: LENGTH(''), LENGTH(' ') y LENGTH(NULL).
--      Esperado: (null) | 1 | (null). Explica el primero en un -- R/.
select  length('') || ' | ' || length(' ') || ' | ' || length(null)
from dual;
--R/ En Oracle la cadena vacía '' ES NULL, por eso LENGTH('') = NULL (no 0).

-- C20. Genera un correo: inicial del nombre + apellido, en minúsculas,
--      + '@empresa.com'. Primero para el 100 y después para el 102.
--      Esperado: sking@empresa.com | lde haan@empresa.com
--      Después corrígelo para quitar el espacio de De Haan.
--      Esperado: ldehaan@empresa.com
-- 1.
select lower(substr(first_name, 1, 1) || last_name) || '@empresa.com' as "Correo"
from employees
where employee_id in (100,102);

--Solucion
select lower(substr(first_name, 1, 1) || replace(last_name, ' ' , '')) || 
       '@empresa.com' as "Correo"
from employees
where employee_id in (100,102);



