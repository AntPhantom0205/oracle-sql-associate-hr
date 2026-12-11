-- conectado como el usuario system
alter session set container = xepdb1;

create user hr identified by &&pwd_hr;

alter user hr default tablespace users
              quota unlimited on users;

alter user hr temporary tablespace temp;

grant create session, create view, alter session, create sequence to hr;
grant create synonym, create database link, resource to hr;

-- luego de creado el usuario hr, crear una conexion con el usuario

-- nota importante: se requieren permisos de sysdba para otorgar a hr

undefine pwd_hr
