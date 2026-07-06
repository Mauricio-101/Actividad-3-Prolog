# Sistema experto ISC - SWI-Prolog

Este sistema usa hechos y reglas para apoyar la elección de materias de ISC.

## Ejecutar

```bash
swipl servidor_isc.pl
```

Abrir:

```text
http://localhost:8080
```

## Reglas incluidas

- No permite cursar una materia si no se aprobó su requisito previo.
- Limita la carga a 4 materias si el promedio es menor que 80 o si el alumno tiene más de una materia reprobada.
- Muestra cuántas veces cursó una materia y sus calificaciones.
- Indica baja académica si reprobó 3 veces la misma materia.
- Encuentra alumnos de alto rendimiento con promedio mayor o igual a 90.
- Muestra materias por semestre y por área.
- Calcula posibles aspirantes para abrir un curso.
