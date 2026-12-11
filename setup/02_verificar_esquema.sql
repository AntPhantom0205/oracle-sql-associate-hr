-- =============================================================
-- 02_verificar_esquema.sql
-- ejecutar conectado como hr. comprueba que la instalacion quedo bien.
-- =============================================================

-- p1. version de la base de datos
select product, version
from   product_component_version;

-- p2. filas por tabla
select 'regions'     as tabla, count(*) as filas from regions     union all
select 'countries',            count(*)          from countries   union all
select 'locations',             count(*)          from locations   union all
select 'departments',           count(*)          from departments union all
select 'jobs',                  count(*)          from jobs        union all
select 'employees',             count(*)          from employees   union all
select 'job_history',           count(*)          from job_history;

-- p3. restricciones deshabilitadas (debe dar 0 filas)
select constraint_name, table_name, status
from   user_constraints
where  status <> 'enabled';

-- p4. objetos invalidos (debe dar 0 filas)
select object_name, object_type
from   user_objects
where  status = 'invalid';

-- p5. estado de los triggers
select trigger_name, status
from   user_triggers
order  by trigger_name;