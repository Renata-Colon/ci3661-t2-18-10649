% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 2: base de datos académica
%  Nombre: Renata Colón
%  Carnet: 1810649
% =====================================================================
:- encoding(utf8).

% ------------------------------------------------- hechos (no los cambies)
% dicta(Profesor, Materia)
dicta(leonardo, ci3661).
dicta(kazuko,   ci3725).
dicta(kazuko,   ci2613).
dicta(junko,    ma1111).

% cursa(Estudiante, Materia): el estudiante está o estuvo inscrito.
cursa(madoka, ma1111).
cursa(madoka, ci2613).
cursa(madoka, ci3661).
cursa(homura, ci2613).
cursa(homura, ci3725).
cursa(homura, ci3661).
cursa(sayaka, ci2613).
cursa(sayaka, ci3661).
cursa(kyoko,  ma1111).
cursa(kyoko,  ci3725).
cursa(mami,   ci3725).

% nota(Estudiante, Materia, Nota), sobre 100. Se aprueba con 50 o más.
nota(madoka, ma1111, 77).
nota(madoka, ci2613, 62).
nota(homura, ci2613, 98).
nota(homura, ci3725, 91).
nota(sayaka, ci2613, 41).
nota(kyoko,  ma1111, 35).
nota(kyoko,  ci3725, 48).
nota(mami,   ci3725, 85).
% Las demás inscripciones todavía no tienen nota (se están cursando).

% requisitos(Materia, Lista): las prelaciones directas de cada materia.
requisitos(ci3661, [ci2613, ci3641]).
requisitos(ci3725, [ci3641, ci2527]).
requisitos(ci3825, [ci2613]).
requisitos(ma1112, [ma1111]).
requisitos(ci2525, [ma1111]).

% ------------------------------------------------- Problema 2

% profesor_de(?Profesor, ?Estudiante)
% Modos de uso:
%   (?, ?), (+, ?), (?, +), (+, +): Profesor y Estudiante pueden ir instanciados o como variables libres.
% Lectura declarativa: Un profesor P le da o dio clases a E si existe una materia M tal que P dicta M y E cursa (o cursó) M.
profesor_de(P, E) :-
    dicta(P, M),
    cursa(E, M).

% aprobado(?Estudiante, ?Materia)
% Modos de uso:
%   (?, ?), (+, ?), (?, +), (+, +): Estudiante y Materia admiten argumentos instanciados o variables libres.
% Lectura declarativa: E aprobó M si la curso y su nota es mayor o igual a 50.
aprobado(E, M) :-
    cursa(E, M),
    nota(E, M, N),
    N >= 50.

% aplazado(?Estudiante)
% Modos de uso:
%   (?), (+): Estudiante puede ir como variable libre o instanciado.
% Lectura declarativa: E esta aplazado si tiene alguna nota estrictamente menor a 50.
aplazado(E) :-
    nota(E, _, N),
    N < 50.

% aprobo_todas(?Estudiante, +Materias)
% Modos de uso:
%   (?, +), (+, +): Estudiante puede ir instanciado o libre; Materias debe estar instanciada como lista de materias.
% Lectura declarativa: E aprobó todas las materias de Materias si Materias es vacía, o si Materias tiene cabeza M y cola 
% Ms, E aprobó M y E aprobó todas las materias en Ms.
% Caso base: Cualquier persona cumple con haber aprobado cero materias
aprobo_todas(_, []).
% Caso recursivo: aprobó la cabeza M y el resto de la lista Ms
aprobo_todas(E, [M | Ms]) :-
    aprobado(E, M),
    aprobo_todas(E, Ms).

% puede_inscribir(?Estudiante, ?Materia)
% Modos de uso:
%   (?, ?), (+, ?), (?, +), (+, +): Estudiante y Materia pueden ir instanciados o como variables libres.
% Lectura declarativa: M tiene requisitos registrados y E aprobó toda esa lista.
puede_inscribir(E, M) :-
    requisitos(M, Ms),
    aprobo_todas(E, Ms).

% companeros(?E1, ?E2)
% Modos de uso:
%   (?, ?), (+, ?), (?, +), (+, +): E1 y E2 pueden ir instanciados o como variables libres.
% Lectura declarativa: E1 y E2 cursan/cursaron la misma materia M y son personas distintas.
companeros(E1, E2) :-
    E1 \== E2,
    cursa(E1, M),
    cursa(E2, M).
    
