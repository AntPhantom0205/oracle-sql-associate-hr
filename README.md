# Oracle SQL Associate – Práctica sobre el esquema HR

Repositorio de preparación para la certificación **Oracle Database SQL Certified
Associate (1Z0-071)**, con ejercicios sobre el esquema de ejemplo HR.

| Examen | Preguntas | Tiempo | Aprobación | Versión validada |
|---|---|---|---|---|
| 1Z0-071 | 63 | 120 min | 63 % | hasta 19c |

## Entorno
- **Local:** Oracle Database XE, PDB `XEPDB1`, usuario `HR`, SQL Developer.

## Estructura
```
oracle-sql-associate-hr/
├── README.md
├── cuaderno_errores.md
├── setup/
│   ├── 00_crear_usuario_hr.sql     ← como SYSTEM
│   ├── 01_crear_esquema_hr.sql     ← como HR (tablas, datos y objetos)
│   └── 02_verificar_esquema.sql    ← como HR (pruebas de instalación)
└── 0N_tema.sql                     ← un archivo de consultas por semana
```

## Instalación
1. Como SYSTEM: `setup/00_crear_usuario_hr.sql` (pide la contraseña de HR).
2. Crear una conexión como HR al servicio `XEPDB1`.
3. Como HR: `setup/01_crear_esquema_hr.sql`.
4. Como HR: `setup/02_verificar_esquema.sql` y comparar con los resultados esperados.

**Reiniciar HR** (después de practicar DML): como SYSTEM en XEPDB1,
`DROP USER hr CASCADE;` y repetir los pasos 1 a 4.

### Resultados esperados de la verificación
| Tabla | Filas |
|---|---|
| REGIONS | 4 |
| COUNTRIES | 25 |
| LOCATIONS | 23 |
| DEPARTMENTS | 27 |
| JOBS | 19 |
| EMPLOYEES | 107 |
| JOB_HISTORY | 10 |

Además: 0 restricciones deshabilitadas, 0 objetos inválidos,
`SECURE_EMPLOYEES` DISABLED y `UPDATE_JOB_HISTORY` ENABLED.

## Contenido
| Semana | Fechas | Tema | Archivo | Estado |
|---|---|---|---|---|
| 1 | 7–13 dic | SELECT, alias, DISTINCT, concatenación, WHERE, ORDER BY, FETCH/OFFSET, variables de sustitución | 01_select.sql | 🟡 En curso |
| 2 | 14–20 dic | Funciones de carácter, número y fecha; TO_CHAR/TO_DATE/TO_NUMBER; NVL, NVL2, NULLIF, COALESCE, CASE, DECODE | 02_funciones.sql | ⚪ Pendiente |
| 3 | 21–27 dic | Funciones de grupo, GROUP BY, HAVING, joins | 03_grupos_joins.sql | ⚪ Pendiente |
| 4 | 28 dic–3 ene | Subconsultas, EXISTS, WITH; UNION, INTERSECT, MINUS | 04_subconsultas_conjuntos.sql | ⚪ Pendiente |
| 5 | 4–10 ene | DML, MERGE, INSERT ALL/FIRST, transacciones | 05_dml_transacciones.sql | ⚪ Pendiente |
| 6 | 11–17 ene | DDL, restricciones, vistas, secuencias, sinónimos, índices, FLASHBACK | 06_ddl_objetos.sql | ⚪ Pendiente |
| 7 | 18–24 ene | Diccionario de datos, GRANT/REVOKE/roles, TIMESTAMP WITH TIME ZONE, INTERVAL | 07_diccionario_seguridad_tiempo.sql | ⚪ Pendiente |
| 8 | 25–30 ene | Repaso final con el cuaderno de errores | [cuaderno_errores.md](cuaderno_errores.md) | ⚪ Pendiente |

## Convenciones
- Cada ejercicio indica el resultado esperado (cantidad de filas o valores clave).
- Las consultas marcadas `-- [23ai]` no son materia del 1Z0-071 y no funcionan en 19c ni en XE 18c/21c.
- Un commit por sesión de estudio.

## Notas del esquema
- El trigger `UPDATE_JOB_HISTORY` está activo: al cambiar `job_id` o `department_id`
  de un empleado, inserta una fila en JOB_HISTORY. Si se cambia dos veces el mismo
  empleado, falla con ORA-00001 (misma PK employee_id + start_date).
- El trigger `SECURE_EMPLOYEES` está deshabilitado.
- La contraseña de HR no se guarda en el repositorio.