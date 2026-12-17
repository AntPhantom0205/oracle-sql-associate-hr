--1 Uppere, lower, Initcap
select upper (last_name), lower(email), Initcap(job_id)
from employees
where employee_id = 100;

select initcap ('SQL course'), -- SQL Course
       initcap ('O''connell'), -- O'Connell
       initcap ('McEwen') --Mcewen Pierde la E mayuscula
from dual;

--Buscar sin importar mayusculas
select last_name from employees where last_name = 'higgins'; -- 0 Filas
select last_name from employees where lower(last_name) = 'higgins' --1 Filas
select last_name from employees where upper(last_name) = 'higgins' --0 Filas

Initcap ('SQL') -- Sql

--2. Concat vs ||

select concat(first_name, last_name)
from employees where employee_id = 100; --StevenKing

select concat(concat(first_name, ' '),last_name)
from employees where employee_id = 100; -- Steven King 
select concat(first_name, ' ',last_name)
from employees where employee_id = 100; --ORA-00909 invalid number of arguments

--Concat acepta exactamente 2 argumentos con 3 da error.
--igual que || ignora el null concat ('A', Null) = 'A'

--Substr (texto, inicio, [largo])
select substr('HelloWorld', 1, 5), --del 1 hasta el 5
       substr('HelloWorld', 6), -- Comieza al 6 letra
       substr('HelloWorld', -5) --Desde el final hacia atras
       substr('HelloWorld', -5, 3) --Wor
       substr('HelloWorld',0, 5) --0 se trata como 1 entonces 0=1
from dual

select substr(job_id, 1, 2), substr(job_id, 4)
from employees where employee_id = 100;
-- > AD | PRES

--Trampas
--El tercer argumento es el LARGO, no la posición final. 
--SUBSTR('DATABASE', 3, 4) da 'TABA', no 'TA'
--Inicio negativo: cuenta desde el final. -1 es el último carácter.
--Largo 0 o negativo: devuelve NULL, no un error.
--Las posiciones empiezan en 1, no en 0.

--4. Length
select last_name, length(last_name)
from employees
where employee_id in (100,102);
-- King 4 | De Hann 7 Tambien cuanta el espacio

select length(''), length(' '), length(null) from dual;
-- Null | 1 | null

--Instr (texto, buscado [inicio], [ocurrencia])
--Devuelve la posición donde aparece el texto buscado.
select instr('Kochhar', 'h'), -- 4 primera h
       instr('Kochhar', 'h', 1, 2), -- 5 segunda h
       instr('Kochhar', 'z'), -- 0 No esta
       instr('HelloWorld', 'o', -1) -- 7 Busca hacia atras desde el final
from dual;
-- Combinado con substr cortar hasta el operador
select job_id,
       substr(job_id, 1, instr(job_id, '_')-1) as area,
       substr(job_id, instr(job_id, '+')+1) as puesto
from employees
where employee_id = 101;

--Trampas 
--si no encuntra el texto devuelve 0 no -1 ni null
--El 4.º argumento es la ocurrencia: la segunda, la tercera… No es una posición.
-- INSTR distingue mayúsculas: INSTR('King', 'k') = 0.

--LPAD Y RPAD (Texto, largo_total, relleno)
select Lpad(salary, 10, '*'),
       rpad(last_name, 12, '.'),
       lpad(last_name, 3)
from employees
where employee_id = 100;

--TRIM, LTRIM,RTRIM
select Trim('K' From 'Kochhar'),
       Trim(leading '0' from '0001230'),
       Trim(Trailing '0' from '0123000'),
       Trim('A' from 'AABCAA'),
       Trim('   Hola   ')
from dual;

select trim('Ko' from 'Kochhar') from dual;
-- → ORA-30001: trim set should have only one character

select LTRIM ('xxyxHello', 'xy'),
       RTRIM ('Hello!!?!', '!?')
from dual;

-- 8. Replace(texto, buscando [reemplazo])
select replace (phone_number, '.', '-'),
       replace (job_id, '_', ' '),
       replace ('JACK and JUE', 'J', 'BL')
from employees
where employee_id = 100;

select replace('Kochhar', 'a') from dual; -- Kochhr sin reemplazo = Borra

--Trampa
--replace cambia todas las apariciones, no solo la primera
-- Sin tercer argumento, o con NULL como tercer argumento, elimina el texto
--buscado
--distingue mayusculas: REPLACE ('King', 'k', 'X') no cambia nada.

-- 9. Funciones anidadas: de adentro hacia afuera
select lower(substr(first_name, 1, 1) || last_name) || '@empresa.com'
from employees
where employee_id = 100;
--SUBSTR(first_name, 1, 1) → 'S'
--'S' || last_name → 'SKing'
--LOWER('SKing') → 'sking'
--'sking' || '@empresa.com' → 'sking@empresa.com'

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


-- C02. Busca 'higgins' (en minúsculas) sin importar cómo está guardado.
--      Esperado: 1 fila.


-- C03. Busca 'KING' (en mayúsculas) sin importar cómo está guardado.
--      Esperado: 2 filas.


-- ---------- B. CONCAT ----------

-- C04. Para el empleado 100: CONCAT(first_name, last_name) y, anidando CONCAT,
--      el nombre completo con espacio.
--      Esperado: StevenKing | Steven King


-- C05. PREDICE: CONCAT(first_name, ' ', last_name)
--      Esperado: ORA-00909.


-- ---------- C. LENGTH y SUBSTR ----------

-- C06. Apellidos con más de 9 caracteres.
--      Esperado: 4 filas (Mikkilineni, Colmenares, Philtanker, Livingston).


-- C07. Apellidos de exactamente 4 caracteres.
--      Esperado: 13 filas. Compáralo con el ejercicio W23 (LIKE 'K___').


-- C08. Prefijos distintos de job_id (las 2 primeras letras).
--      Esperado: 11 filas.


-- C09. Para el empleado 101: las 3 primeras y las 3 últimas letras del apellido.
--      Esperado: Koc | har


-- C10. Para los empleados 100 y 101: la parte de job_id DESPUÉS del guion bajo,
--      usando SUBSTR + INSTR (no escribas la posición a mano).
--      Esperado: PRES | VP


-- ---------- D. INSTR ----------

-- C11. Para el empleado 101: posición de la primera 'h', de la segunda 'h'
--      y de la 'z' en su apellido.
--      Esperado: 4 | 5 | 0


-- C12. Apellidos que contienen 'ss' sin importar mayúsculas (usa INSTR).
--      Esperado: 3 filas (Weiss, Russell, Bissot).


-- ---------- E. LPAD / RPAD ----------

-- C13. Para el empleado 100: salary rellenado a 10 con '*' por la izquierda,
--      y last_name rellenado a 12 con '.' por la derecha.
--      Esperado: *****24000 | King........


-- C14. PREDICE: LPAD(last_name, 3) para el empleado 101.
--      Esperado: Koc


-- ---------- F. TRIM ----------

-- C15. a) TRIM('K' FROM last_name) para el empleado 101
--      b) Desde DUAL: quita los ceros de la izquierda de '000123'
--      c) Desde DUAL: quita los ceros de la derecha de '1230000'
--      Esperado: ochhar | 123 | 123


-- C16. PREDICE: TRIM('Ko' FROM last_name) para el empleado 101.
--      Después haz lo mismo con LTRIM.
--      Esperado: ORA-30001 | chhar


-- ---------- G. REPLACE ----------

-- C17. Para el empleado 100: el teléfono con '-' en lugar de '.',
--      y el job_id con espacio en lugar de '_'.
--      Esperado: 515-123-4567 | AD PRES


-- C18. Para el empleado 101: el apellido sin ninguna letra 'a'.
--      Esperado: Kochhr


-- ---------- H. NULL y anidadas ----------

-- C19. Desde DUAL: LENGTH(''), LENGTH(' ') y LENGTH(NULL).
--      Esperado: (null) | 1 | (null). Explica el primero en un -- R/.


-- C20. Genera un correo: inicial del nombre + apellido, en minúsculas,
--      + '@empresa.com'. Primero para el 100 y después para el 102.
--      Esperado: sking@empresa.com | lde haan@empresa.com
--      Después corrígelo para quitar el espacio de De Haan.
--      Esperado: ldehaan@empresa.com