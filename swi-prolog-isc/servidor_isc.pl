/*
  Sistema Experto ISC - SWI-Prolog
  Descripción: servidor REST para recomendar materias respetando seriación,
  promedio, reprobadas, historial académico y reglas de baja.
*/

:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_json)).
:- use_module(library(http/http_parameters)).
:- use_module(library(lists)).

:- initialization(main, main).

% -----------------------------
% Rutas del servidor
% -----------------------------
:- http_handler(root(.), inicio, []).
:- http_handler(root(materias), endpoint_materias, []).
:- http_handler(root(alumnos), endpoint_alumnos, []).
:- http_handler(root('alumnos/alto-rendimiento'), endpoint_alto_rendimiento, []).
:- http_handler(root('materias/semestre/'), endpoint_materias_semestre, [prefix]).
:- http_handler(root('materias/area/'), endpoint_materias_area, [prefix]).
:- http_handler(root('alumno/'), endpoint_alumno, [prefix]).
:- http_handler(root('curso/'), endpoint_curso, [prefix]).

main(_) :-
    Puerto = 8080,
    format('Servidor ISC iniciado en http://localhost:~w~n', [Puerto]),
    http_server(http_dispatch, [port(Puerto)]).

% -----------------------------
% Base de conocimiento
% materia(Clave, Nombre, Semestre, Area).
% seriacion(Materia, Requisito).
% alumno(Alumno, Nombre).
% curso(Alumno, Materia, Calificacion).
% -----------------------------

materia(calculo_i, 'Calculo I', 1, matematicas).
materia(algebra_lineal, 'Algebra Lineal', 1, matematicas).
materia(programacion_i, 'Programacion I', 1, programacion).
materia(fundamentos_isc, 'Fundamentos de ISC', 1, formacion_basica).
materia(calculo_ii, 'Calculo II', 2, matematicas).
materia(programacion_ii, 'Programacion II', 2, programacion).
materia(estructura_datos, 'Estructura de Datos', 3, programacion).
materia(base_datos, 'Base de Datos', 4, bases_datos).
materia(redes, 'Redes de Computadoras', 5, redes).
materia(ingenieria_software, 'Ingenieria de Software', 5, software).
materia(seguridad_informatica, 'Seguridad Informatica', 7, ciberseguridad).
materia(inteligencia_artificial, 'Inteligencia Artificial', 8, inteligencia_artificial).

seriacion(calculo_ii, calculo_i).
seriacion(programacion_ii, programacion_i).
seriacion(estructura_datos, programacion_ii).
seriacion(base_datos, estructura_datos).
seriacion(redes, programacion_ii).
seriacion(ingenieria_software, programacion_ii).
seriacion(seguridad_informatica, redes).
seriacion(inteligencia_artificial, estructura_datos).

alumno(ana, 'Ana Lopez').
alumno(carlos, 'Carlos Perez').
alumno(luis, 'Luis Gomez').
alumno(maria, 'Maria Hernandez').
alumno(jorge, 'Jorge Ramirez').

% Ana: alto rendimiento
curso(ana, calculo_i, 95).
curso(ana, algebra_lineal, 92).
curso(ana, programacion_i, 98).
curso(ana, fundamentos_isc, 94).
curso(ana, programacion_ii, 91).

% Carlos: promedio menor a 80 y una reprobada
curso(carlos, calculo_i, 70).
curso(carlos, algebra_lineal, 75).
curso(carlos, programacion_i, 85).
curso(carlos, fundamentos_isc, 78).
curso(carlos, calculo_ii, 55).

% Luis: tiene mas de una reprobada, carga limitada
curso(luis, calculo_i, 60).
curso(luis, calculo_i, 80).
curso(luis, programacion_i, 58).
curso(luis, algebra_lineal, 65).
curso(luis, fundamentos_isc, 90).

% Maria: debe darse de baja por reprobar 3 veces calculo_i
curso(maria, calculo_i, 50).
curso(maria, calculo_i, 55).
curso(maria, calculo_i, 59).
curso(maria, programacion_i, 82).

% Jorge: avance normal
curso(jorge, calculo_i, 88).
curso(jorge, algebra_lineal, 81).
curso(jorge, programacion_i, 79).
curso(jorge, fundamentos_isc, 85).
curso(jorge, programacion_ii, 77).
curso(jorge, estructura_datos, 74).

% -----------------------------
% Reglas del sistema experto
% -----------------------------

aprobado(Alumno, Materia) :-
    curso(Alumno, Materia, Calificacion),
    Calificacion >= 70.

reprobado(Alumno, Materia) :-
    curso(Alumno, Materia, Calificacion),
    Calificacion < 70.

calificaciones(Alumno, Materia, Calificaciones) :-
    findall(Calificacion, curso(Alumno, Materia, Calificacion), Calificaciones).

veces_cursada(Alumno, Materia, Veces) :-
    calificaciones(Alumno, Materia, Calificaciones),
    length(Calificaciones, Veces).

promedio_general(Alumno, Promedio) :-
    findall(Calificacion, curso(Alumno, _, Calificacion), Calificaciones),
    sum_list(Calificaciones, Suma),
    length(Calificaciones, Total),
    Total > 0,
    Promedio is round((Suma / Total) * 100) / 100.

materias_reprobadas_distintas(Alumno, Total) :-
    setof(Materia, reprobado(Alumno, Materia), Materias), !,
    length(Materias, Total).
materias_reprobadas_distintas(_, 0).

alto_rendimiento(Alumno) :-
    promedio_general(Alumno, Promedio),
    Promedio >= 90.

baja_academica(Alumno, Materia) :-
    findall(Calificacion, (curso(Alumno, Materia, Calificacion), Calificacion < 70), Reprobadas),
    length(Reprobadas, Veces),
    Veces >= 3.

requisito_cumplido(Alumno, Materia) :-
    \+ seriacion(Materia, _).
requisito_cumplido(Alumno, Materia) :-
    seriacion(Materia, Requisito),
    aprobado(Alumno, Requisito).

puede_cursar_materia(Alumno, Materia) :-
    alumno(Alumno, _),
    materia(Materia, _, _, _),
    \+ aprobado(Alumno, Materia),
    requisito_cumplido(Alumno, Materia),
    \+ baja_academica(Alumno, _).

carga_maxima(Alumno, 4) :-
    promedio_general(Alumno, Promedio),
    materias_reprobadas_distintas(Alumno, Reprobadas),
    (Promedio < 80 ; Reprobadas > 1), !.
carga_maxima(_, 6).

materias_recomendadas(Alumno, Recomendadas) :-
    carga_maxima(Alumno, Max),
    findall(Materia, puede_cursar_materia(Alumno, Materia), Todas),
    primeros(Max, Todas, Recomendadas).

primeros(0, _, []) :- !.
primeros(_, [], []) :- !.
primeros(N, [X|Xs], [X|Ys]) :-
    N > 0,
    N1 is N - 1,
    primeros(N1, Xs, Ys).

aspirante(Materia, Alumno) :-
    puede_cursar_materia(Alumno, Materia).

posibles_aspirantes(Materia, Total, Aspirantes) :-
    findall(Alumno, aspirante(Materia, Alumno), Lista),
    sort(Lista, Aspirantes),
    length(Aspirantes, Total).

% -----------------------------
% Utilidades JSON
% -----------------------------

json_materia(Materia, _{clave:Materia, nombre:Nombre, semestre:Semestre, area:Area}) :-
    materia(Materia, Nombre, Semestre, Area).

json_alumno(Alumno, _{id:Alumno, nombre:Nombre, promedio:Promedio}) :-
    alumno(Alumno, Nombre),
    promedio_general(Alumno, Promedio).

json_historial(Alumno, Materia, _{materia:Materia, veces_cursada:Veces, calificaciones:Calificaciones}) :-
    veces_cursada(Alumno, Materia, Veces),
    Veces > 0,
    calificaciones(Alumno, Materia, Calificaciones).

% -----------------------------
% Endpoints
% -----------------------------

inicio(_Request) :-
    reply_json_dict(_{
        sistema:'Sistema Experto ISC',
        endpoints:[
            '/materias',
            '/materias/semestre/1',
            '/materias/area/programacion',
            '/alumnos',
            '/alumnos/alto-rendimiento',
            '/alumno/ana/historial',
            '/alumno/ana/baja',
            '/alumno/ana/recomendadas',
            '/curso/calculo_ii/aspirantes'
        ]
    }).

endpoint_materias(_Request) :-
    findall(JSON, json_materia(_, JSON), Materias),
    reply_json_dict(_{materias:Materias}).

endpoint_alumnos(_Request) :-
    findall(JSON, json_alumno(_, JSON), Alumnos),
    reply_json_dict(_{alumnos:Alumnos}).

endpoint_alto_rendimiento(_Request) :-
    findall(JSON, (alto_rendimiento(Alumno), json_alumno(Alumno, JSON)), Alumnos),
    reply_json_dict(_{alto_rendimiento:Alumnos}).

endpoint_materias_semestre(Request) :-
    memberchk(path(Path), Request),
    atom_concat('/materias/semestre/', SemestreAtom, Path),
    atom_number(SemestreAtom, Semestre),
    findall(JSON, (materia(M, _, Semestre, _), json_materia(M, JSON)), Materias),
    reply_json_dict(_{semestre:Semestre, materias:Materias}).

endpoint_materias_area(Request) :-
    memberchk(path(Path), Request),
    atom_concat('/materias/area/', AreaAtom, Path),
    findall(JSON, (materia(M, _, _, AreaAtom), json_materia(M, JSON)), Materias),
    reply_json_dict(_{area:AreaAtom, materias:Materias}).

endpoint_alumno(Request) :-
    memberchk(path(Path), Request),
    atom_concat('/alumno/', Resto, Path),
    atomic_list_concat([AlumnoAtom, Accion], '/', Resto),
    responder_alumno(AlumnoAtom, Accion).

responder_alumno(Alumno, historial) :-
    findall(
        JSON,
        (
            materia(Materia, _, _, _),
            json_historial(Alumno, Materia, JSON)
        ),
        Historial
    ),
    reply_json_dict(_{alumno:Alumno, historial:Historial}).

responder_alumno(Alumno, baja) :-
    findall(Materia, baja_academica(Alumno, Materia), Materias),
    ( Materias = [] -> Baja = false ; Baja = true ),
    reply_json_dict(_{alumno:Alumno, baja:Baja, materias_con_3_reprobadas:Materias}).

responder_alumno(Alumno, recomendadas) :-
    materias_recomendadas(Alumno, Recomendadas),
    carga_maxima(Alumno, CargaMaxima),
    findall(JSON, (member(M, Recomendadas), json_materia(M, JSON)), MateriasJSON),
    reply_json_dict(_{alumno:Alumno, carga_maxima:CargaMaxima, recomendadas:MateriasJSON}).

responder_alumno(Alumno, promedio) :-
    promedio_general(Alumno, Promedio),
    reply_json_dict(_{alumno:Alumno, promedio:Promedio}).

responder_alumno(Alumno, _) :-
    reply_json_dict(_{error:'Accion no encontrada', alumno:Alumno}, [status(404)]).

endpoint_curso(Request) :-
    memberchk(path(Path), Request),
    atom_concat('/curso/', Resto, Path),
    atomic_list_concat([MateriaAtom, aspirantes], '/', Resto),
    posibles_aspirantes(MateriaAtom, Total, Aspirantes),
    reply_json_dict(_{materia:MateriaAtom, total_aspirantes:Total, aspirantes:Aspirantes}).
