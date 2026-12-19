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

-- =============================================================
-- DÍA 2: Funciones de número y de fecha
-- =============================================================

-- D00. Configura la sesión para cambiar el idioma de las fechasd y su formato:
ALTER SESSION SET NLS_DATE_LANGUAGE = 'AMERICAN';
ALTER SESSION SET NLS_DATE_FORMAT   = 'DD-MON-RR';

-- ---------- A. Números ----------

-- N01. Desde DUAL: ROUND(45.926, 2), ROUND(45.926, 0), ROUND(45.926, -1).
--      Esperado: 45.93 | 46 | 50
select round(45.926, 2) || ' | ' || round(45.926, 0) || ' | ' || round(45.926,-1)
from dual;

-- N02. Lo mismo con TRUNC.
--      Esperado: 45.92 | 45 | 40
select trunc(45.926, 2) || ' | ' || trunc(45.926, 0) || ' | ' || trunc(45.926,-1)
from dual;

-- N03. Desde DUAL: ROUND(-45.5), TRUNC(-45.9), CEIL(-45.1), FLOOR(-45.1).
--      Esperado: -46 | -45 | -45 | -46
select round(-45.5) || ' | ' || 
       trunc(-45.9) || ' | ' || 
       ceil(-45.1) || ' | ' || 
       floor(-45.1)
from dual;

-- N04. Desde DUAL: MOD(1600, 300), MOD(-7, 3), MOD(7, -3), MOD(5, 0).
--      Esperado: 100 | -1 | 1 | 5
select mod(1600, 300) || ' | ' || 
       mod(-7, 3) || ' | ' || 
       mod(7,-3) || ' | ' || 
       mod(5, 0)
from dual;

-- N05. Para el empleado 101: salary/30 con ROUND a 2, TRUNC a 2, CEIL y FLOOR.
--      Esperado: 566.67 | 566.66 | 567 | 566
select round(salary/30, 2) || ' | ' || 
       trunc(salary/30, 2) || ' | ' || 
       ceil(salary/30) || ' | ' || 
       floor(salary/30)
from employees
where employee_id = 101;

-- N06. Empleados con employee_id par.
--      Esperado: 54 filas.
select employee_id, last_name
from employees
where mod(employee_id, 2) = 0
order by employee_id;

-- N07. Salario anual redondeado a miles, para los empleados 104, 105 y 107.
--      Esperado: Ernst 72000 | Austin 58000 | Lorentz 50000
select last_name || ' ' || round(salary * 12, -3)
from employees
where employee_id in (104, 105, 107);
--R/ Primero se calcula el anual (salary * 12) y después se redondea a miles (-3).

-- N08. Aumento del 15.5 %: salary * 1.155 con ROUND y con TRUNC (sin decimales),
--      para los empleados 100, 107 y 132.
--      Esperado: King 27720/27720 | Lorentz 4851/4851 | Olson 2426/2425
select last_name || ' ' || round (salary * 1.155) || '/' || trunc (salary * 1.155)
from employees
where employee_id in (100, 107, 132);

-- ---------- B. Fechas ----------

-- D01. Para el empleado 100: hire_date, ADD_MONTHS a 6 meses, LAST_DAY
--      y NEXT_DAY 'FRIDAY'.
--      Esperado: 17-JUN-03 | 17-DEC-03 | 30-JUN-03 | 20-JUN-03
select hire_date,
       ADD_MONTHS(hire_date, 6),
       LAST_DAY(hire_date),
       NEXT_DAY(hire_date, 'FRIDAY')
from employees
where employee_id = 100;

-- D02. Desde DUAL: ADD_MONTHS de DATE '2026-01-31' + 1, de DATE '2026-02-28' + 1
--      y de DATE '2026-01-15' - 2.
--      Esperado: 28-FEB-26 | 31-MAR-26 | 15-NOV-25. Explica el segundo.
select ADD_MONTHS(DATE '2026-01-31', 1),
       ADD_MONTHS(DATE '2026-02-28', 1),
       ADD_MONTHS(DATE '2026-01-15', -2)
from dual;
--R/El 28 de febrero es el ultimo dia de febrero al sumar otro mes oracle 
--reconoce que la fecha original era el ultimo dia del mes y conserva esa condicion.

-- D03. Desde DUAL: MONTHS_BETWEEN de ('2026-03-15', '2026-01-15'),
--      de ('2026-01-15', '2026-03-15') y de ('2026-03-01', '2026-01-15')
--      redondeado a 2 decimales.
--      Esperado: 2 | -2 | 1.55
select round (MONTHS_BETWEEN(date '2026-03-15',
                             date '2026-01-15'),2),
       round (MONTHS_BETWEEN(date '2026-01-15',
                             date '2026-03-15'),2),
       round (MONTHS_BETWEEN(date '2026-03-01',
                             date '2026-01-15'),2)
from dual;

-- D04. Desde DUAL (el 16-DEC-26 es miércoles): NEXT_DAY de esa fecha con
--      'WEDNESDAY' y con 'FRIDAY'.
--      Esperado: 23-DEC-26 | 18-DEC-26. Explica el primero.
select NEXT_DAY(DATE '2026-12-16', 'WEDNESDAY'),
       NEXT_DAY(DATE '2026-12-16', 'FRIDAY')
from dual;
--R/ Se busca el siguiente miercoles como ya es miercoles entonces se busca el
-- miercoles de la proxima semana.

-- D05. Desde DUAL: LAST_DAY de febrero de 2026 y de febrero de 2028.
--      Esperado: 28-FEB-26 | 29-FEB-28
select LAST_DAY(DATE '2026-02-01'),
       LAST_DAY(DATE '2028-02-01')
from dual;

-- D06. Desde DUAL: ROUND y TRUNC con 'MONTH' de DATE '2026-12-15' y de DATE '2026-12-16'.
--      Esperado: ROUND 01-DEC-26 y 01-JAN-27 | TRUNC 01-DEC-26 en ambos.
select round(DATE '2026-12-15', 'MONTH'),
       round(DATE '2026-12-16', 'MONTH'),
       trunc(DATE '2026-12-15', 'MONTH'),
       trunc(DATE '2026-12-16', 'MONTH')
from dual;

-- D07. Desde DUAL: ROUND con 'YEAR' de DATE '2026-06-30' y de DATE '2026-07-01'.
--      Esperado: 01-JAN-26 | 01-JAN-27
select round(DATE '2026-06-30', 'YEAR'),
       round(DATE '2026-07-01', 'YEAR')
from dual;

-- D08. Para los empleados 100 y 101: ROUND y TRUNC con 'YEAR' de hire_date.
--      Esperado: King 01-JAN-03 / 01-JAN-03 | Kochhar 01-JAN-06 / 01-JAN-05
select last_name,
       ROUND(hire_date, 'YEAR') as redondeado,
       TRUNC(hire_date, 'YEAR') as truncado
from employees
WHERE employee_id IN (100, 101);

-- D09. Contratados en 2005 usando TRUNC(hire_date, 'YEAR') (sin BETWEEN).
--      Esperado: 29 filas (igual que W12).
select last_name, hire_date
from employees
where trunc(hire_date, 'YEAR') = DATE '2005-01-01'
order by hire_date;

-- D10. Contratados el día 1 de un mes, usando TRUNC(…, 'MONTH').
--      Esperado: 4 filas (Kaufling, Russell, McEwen, McCain).
select last_name, hire_date
from employees
where hire_date = trunc(hire_date, 'MONTH')
order by last_name;

-- D11. Contratados el último día de un mes, usando LAST_DAY.
--      Esperado: 1 fila (Sciarra).
select last_name, hire_date
from employees
where hire_date = LAST_DAY(hire_date);

-- D12. Para el empleado 100: meses completos trabajados al 31 de diciembre de 2026.
--      Esperado: 282
select last_name,
       trunc(MONTHS_BETWEEN(DATE '2026-12-31', hire_date)) as meses
from employees
where employee_id = 100;

-- D13. Para el empleado 100: el primer lunes después de cumplir 6 meses
--      (anida NEXT_DAY y ADD_MONTHS).
--      Esperado: 22-DEC-03
select last_name,
       NEXT_DAY(ADD_MONTHS(hire_date, 6), 'MONDAY') as primer_lunes
from employees
WHERE employee_id = 100;

-- D14. DESAFÍO: empleados con MONTHS_BETWEEN(DATE '2008-01-01', hire_date) < 6.
--      Esperado: 18 filas. ¿Por qué aparecen los contratados en 2008,
--      que son DESPUÉS de esa fecha? Explica en un -- R/.
select last_name,
       hire_date,
       MONTHS_BETWEEN(DATE '2008-01-01', hire_date) as meses
from employees
where MONTHS_BETWEEN(DATE '2008-01-01', hire_date) < 6
order by hire_date;

-- R/: Aparecen empleados contratados después del 01-JAN-08
-- porque MONTHS_BETWEEN devuelve valores negativos cuando
-- la segunda fecha es posterior a la primera. Los valores
-- negativos también cumplen la condición de ser menores que 6.

-- =============================================================
-- DÍA 3: Funciones de conversión
-- =============================================================

-- K00. Configura la sesión:
ALTER SESSION SET NLS_DATE_LANGUAGE = 'AMERICAN';
ALTER SESSION SET NLS_DATE_FORMAT   = 'DD-MON-RR';

-- ---------- A. Conversión implícita ----------

-- K01. Desde DUAL: '5' + 3, '5' || 3 y '10' || 5 + 1.
--      Esperado: 8 | 53 | 106. Explica el tercero.
select
    '5' + 3,
    '5' || 3,
    '10' || 5 + 1
from dual;
--R/ Primero se resuelve la suma 5 + 1 = 6 
-- despues la concatenacion '10' || '6' = '106'

-- K02. PREDICE: SELECT 'abc' + 1 FROM dual;
--      Esperado: falla (ORA-01722).
select 'abc' + 1
from dual;

-- K03. Busca a King comparando salary con el TEXTO '24000'.
--      Esperado: 1 fila, sin error.
select last_name, salary
from employees
where salary = '24000';

-- ---------- B. TO_CHAR con fechas ----------

-- K04. Para el empleado 100: hire_date con formato DD/MM/YYYY.
--      Esperado: 17/06/2003
select to_char (hire_date, 'DD/MM/YYYY') as fecha
from employees
where employee_id = 100;

-- K05. Para el empleado 100: LENGTH de TO_CHAR(hire_date, 'Month')
--      y de TO_CHAR(hire_date, 'fmMonth').
--      Esperado: 9 | 4
select length(to_char(hire_date, 'Month')) as longitud1,
       length(to_char(hire_date, 'fmMonth')) as longitud2
from employees
where employee_id = 100;

-- K06. Para el empleado 100: 'fmDay, DD "de" Month "de" YYYY'.
--      Esperado: Tuesday, 17 de June de 2003
select to_char(hire_date, 'fmDay, DD "de" Month "de" YYYY') as fecha
from employees 
where employee_id = 100;

-- K07. Para el empleado 100: 'fmDdspth "of" Month YYYY'.
--      Esperado: Seventeenth of June 2003
select to_char(hire_date, 'fmDdspth "of" Month YYYY') as fecha
from employees
where employee_id = 100;

-- K08. Para el empleado 100: 'DD-MON-YYYY HH24:MI:SS'.
--      Esperado: 17-JUN-2003 00:00:00
select to_char(hire_date, 'DD-MON-YYYY HH24:MI:SS')
from employees
where employee_id = 100;

-- K09. PREDICE: TO_CHAR(SYSDATE, 'HH24:MI') y TO_CHAR(SYSDATE, 'HH24:MM').
--      Esperado: la segunda muestra 12 después de los dos puntos. Explica por qué.
select to_char(SYSDATE, 'HH24:MI') as hora_correcta,
       to_char(SYSDATE, 'HH24:MM') as hora_incorrecta
from dual;
--R/ MM = mes| MI = minutos.

-- ---------- C. TO_CHAR con números ----------

-- K10. Para el empleado 100: salary con '$99,999.00' y con 'fm$99,999.00'.
--      Esperado: ' $24,000.00' | '$24,000.00'
--      (usa LENGTH para comprobar el espacio: 11 y 10)
select to_char(salary, '$99,999.00') as formato1,
       to_char(salary, 'fm$99,999.00') as formato2,
       length(to_char(salary, '$99,999.00')) as longitud1,
       length(to_char(salary, 'fm$99,999.00')) as longitud2
from employees
where employee_id = 100;

-- K11. PREDICE: salary de King con '$9,999'.
--      Esperado: una cadena de #
select to_char(salary, '9,999') -- El formato no alcanza
from employees
where last_name = 'King';

-- K12. Para el empleado 107: salary con '09999'.
--      Esperado: ' 04200'
select to_char(salary, '09999')
from employees
where employee_id = 107;

-- K13. Desde DUAL: -500 con '999MI' y con '999PR'.
--      Esperado: 500- | <500>
select to_char(-500, '999MI') as formato1,
       to_char(-500, '999PR') as formato2
from dual;

-- ---------- D. TO_NUMBER y TO_DATE ----------

-- K14. Desde DUAL: TO_NUMBER('$24,000.00', '$99,999.00') y después TO_NUMBER('24,000').
--      Esperado: 24000 | falla
select to_number('$24,000.00', '$99,999.00') as numero1
from dual;

select ('24,000') as numero2
from dual;

-- K15. Busca a King comparando hire_date con TO_DATE('17-06-2003', 'DD-MM-YYYY').
--      Esperado: 1 fila.
select last_name, hire_date
from employees
where hire_date = to_date('17-06-2003', 'DD-MM-YYYY');

-- K16. Desde DUAL: TO_DATE('June 17, 2003', 'Month DD, YYYY').
--      Esperado: 17-JUN-03
select to_date('June 17, 2003', 'Month DD, YYYY')
from dual;

-- K17. Desde DUAL: el año (YYYY) de TO_DATE('17-JUN-95', 'DD-MON-RR')
--      y de TO_DATE('17-JUN-95', 'DD-MON-YY').
--      Esperado: 1995 | 2095. Explica la diferencia.
select to_char(to_date('17-JUN-95','DD-MON-RR'), 'YYYY') as formato_rr,
       to_char(to_date('17-JUN-95','DD-MON-YY'), 'YYYY') as formato_yy
from dual;
--R/ YY siempre usa el siglo actual: 95 → 2095.
--   RR mira la mitad del siglo: como el año actual (26) esta en 00-49
--   y 95 está en 50-99, usa el siglo anterior: 1995.

-- K18. Desde DUAL: TO_DATE('17-6-2003', 'DD-MM-YYYY') y después con 'fxDD-MM-YYYY'.
--      Esperado: 17-JUN-03 | falla
select to_date('17-6-2003', 'DD-MM-YYYY')
from dual;

select to_date('17-6-2003', 'fxDD-MM-YYYY')
from dual;
--R/ Sin fx, Oracle es flexible y acepta '6' para MM.
--   Con fx exige que el texto coincida exacto: MM pide 2 dígitos ('06').

--Con fx MM pierde el 0 haciendo que Oracle deje de ser flexible.
-- ---------- E. Conversión en WHERE ----------

-- K19. Contratados en junio, de dos formas:
--      a) TO_CHAR(hire_date, 'MM') = '06'
--      b) TO_CHAR(hire_date, 'fmMonth') = 'June'
--      c) TO_CHAR(hire_date, 'Month') = 'June'   (sin fm)
--      Esperado: 11 | 11 | 0. Explica el tercero.
select count(*)
from employees
where to_char(hire_date, 'MM')= '06';

select count(*)
from employees
where to_char(hire_date, 'fmMonth') = 'June';

select count(*)
from employees
where to_char(hire_date, 'Month') = 'June';
--R/ Porque Month, sin FM agrega espacios al final del nombre del mes,en realidad
--Oracle esta comparando algo parecido a:
--   'June     ' = 'June'  = FALSE

-- K20. Para el empleado 102: 'Contratado el ' + la fecha con el formato
--      'fmDD "de" Month "de" YYYY'.
--      Esperado: Contratado el 13 de January de 2001
select 'Contratado el ' || to_char(hire_date, 
'fmDD "de" Month "de" YYYY') as informacion
from employees
where employee_id = 102;

select last_name, 'HUGO' as PENE_DE_OSO from employees;