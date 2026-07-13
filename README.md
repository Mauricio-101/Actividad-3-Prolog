# Actividad-3-Prolog

# Actividad 3 - Sistemas Expertos con Prolog, Tau-Prolog y Go

## Información del equipo

**Materia:** Programación Avanzada

**Profesor:** Jesús Alejandro Flores Hernández

**Carrera:** Ingeniería en Sistemas Computacionales

| Matrícula | Nombre |
|-----------|--------------------------------------------|
| 190895 | Mauricio Santiago Castillo Domínguez |
| 221204 | Fernando Alfaro Montalvo |
| 220292 | Gustavo Adolfo Morales Esparza |

---

# Descripción del proyecto

Este proyecto implementa tres Sistemas Expertos utilizando diferentes tecnologías de programación lógica y de propósito general, con el objetivo de resolver problemas mediante reglas, hechos y razonamiento automático.

Los sistemas desarrollados son:

1. **Sistema Experto en SWI-Prolog**
   - Recomendación de materias para alumnos del programa educativo de Ingeniería en Sistemas Computacionales.
   - Respeta la seriación de materias.
   - Calcula el promedio general del alumno.
   - Controla la carga máxima de materias según el desempeño académico.
   - Determina alumnos de alto rendimiento.
   - Detecta bajas académicas por reprobar una materia tres veces.
   - Consulta materias por semestre y área.
   - Calcula los posibles aspirantes para abrir una materia.
   - Implementado mediante un servidor HTTP con diferentes endpoints REST.

2. **Sistema Experto en Tau-Prolog**
   - Administración de proyectos de software.
   - Control de desarrolladores clasificados como Junior, Avanzado y Senior.
   - Asignación de personal dependiendo del nivel del proyecto.
   - Consulta del personal disponible.
   - Verificación de disponibilidad de recursos humanos.
   - Indica el personal que hace falta contratar.
   - Implementado mediante una interfaz web utilizando Tau-Prolog.

3. **Sistema Experto en Go**
   - Gestión de ingredientes para un menú de platillos.
   - Consulta de ingredientes de cada platillo.
   - Verificación de disponibilidad de ingredientes.
   - Muestra los ingredientes faltantes para preparar un platillo.

---

# Estructura del proyecto

```
Actividad3-Prolog
│
├── README.md
├── .gitignore
│
├── swi-prolog-isc
│   ├── servidor_isc.pl
│   └── README.md
│
├── tau-prolog-proyectos
│   ├── index.html
│   └── README.md
│
└── go-chef
    ├── main.go
    └── README.md
```

---

# Tecnologías utilizadas

- SWI-Prolog 10
- Tau-Prolog
- Go
- HTML5
- JavaScript
- CSS3

---

# Sistema 1 - SWI-Prolog

## Requisitos

- SWI-Prolog 10 o superior.

## Ejecución

Entrar a la carpeta:

```bash
cd swi-prolog-isc
```

Ejecutar:

```bash
swipl servidor_isc.pl
```

o bien:

```bash
swipl
```

y cargar el archivo:

```prolog
consult('servidor_isc.pl').
main(_).
```

El servidor iniciará en:

```
http://localhost:8080
```

### Endpoints

```
/
```

```
/alumnos
```

```
/alumnos/alto-rendimiento
```

```
/materias
```

```
/materias/semestre/1
```

```
/materias/area/programacion
```

```
/alumno/ana/promedio
```

```
/alumno/ana/historial
```

```
/alumno/ana/recomendadas
```

```
/alumno/ana/baja
```

```
/curso/calculo_ii/aspirantes
```

---

# Sistema 2 - Tau-Prolog

Abrir el archivo:

```
tau-prolog-proyectos/index.html
```

en cualquier navegador moderno.

Permite realizar las siguientes consultas:

- Listar desarrolladores.
- Listar proyectos.
- Verificar disponibilidad de personal.
- Consultar personal faltante para un proyecto.

---

# Sistema 3 - Go

Entrar a la carpeta:

```bash
cd go-chef
```

Ejecutar:

```bash
go run main.go
```

El sistema permite:

- Listar platillos.
- Consultar ingredientes.
- Verificar si un platillo puede prepararse.
- Mostrar ingredientes faltantes.

---

# Funcionalidades implementadas

## Sistema SWI-Prolog

- ✔ Seriación de materias.
- ✔ Historial académico.
- ✔ Promedio general.
- ✔ Control de carga académica.
- ✔ Baja académica.
- ✔ Alto rendimiento.
- ✔ Materias por semestre.
- ✔ Materias por área.
- ✔ Aspirantes para apertura de cursos.

## Sistema Tau-Prolog

- ✔ Lista de desarrolladores.
- ✔ Lista de proyectos.
- ✔ Verificación de personal.
- ✔ Consulta de personal faltante.

## Sistema Go

- ✔ Lista de platillos.
- ✔ Ingredientes por platillo.
- ✔ Validación de ingredientes.
- ✔ Ingredientes faltantes.

---

# Conclusiones

Durante el desarrollo de esta actividad se aplicaron los conceptos fundamentales de programación lógica utilizando Prolog y Tau-Prolog, así como el desarrollo de un sistema experto en Go. Se implementaron reglas, hechos y consultas para resolver problemas relacionados con el ámbito académico, la administración de proyectos y la gestión de ingredientes de un menú.

Los tres sistemas cumplen con los requerimientos establecidos para la actividad y permiten demostrar el uso práctico de sistemas expertos mediante diferentes tecnologías.

---

## Repositorio

Repositorio GitHub correspondiente a la Actividad 3 de Programación Avanzada.
