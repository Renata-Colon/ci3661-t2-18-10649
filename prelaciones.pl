% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Renata Colon
%  Carnet: 1810649
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B)
% Lectura declarativa: 'A' prela a 'B' de forma directa o indirecta mediante una cantidad de prelaciones que comienzan en
% 'A' y llegan a 'B'. Usando ':-' para representar el si.
prelacion_total(A, B) :-
    prela(A, B).
prelacion_total(A, B) :-
    prelacion_total(C, B),
    prela(A, C).
    

% cadena(?A, ?B, ?Camino)
% Lectura declarativa: Camino es la secuencia ordenada de materias desde A hasta B donde cada materia es prelación directa
% de la siguiente.
cadena(A, B, [A, B]) :-
    prela(A, B).
cadena(A, B, [A | Resto]) :-
    prela(A, C),
    cadena(C, B, Resto).

% no_miembro(+X, +Lista)
% Lectura declarativa: El átomo X no aparece como elemento en Lista.
no_miembro(_, []).
no_miembro(X, [Cabeza | Cola]) :-
    X \= Cabeza,
    no_miembro(X, Cola).

% cadena_segura_aux(+Actual, +B, +Visitados, -Camino)
% Lectura declarativa: Camino es una ruta simple (sin nodos repetidos) desde el inicio hasta B pasando por Actual, dado el 
% historial inverso Visitados.
cadena_segura_aux(Actual, B, Visitados, Camino) :-
    prela(Actual, B),
    no_miembro(B, Visitados),
    reverse([B | Visitados], Camino).
cadena_segura_aux(Actual, B, Visitados, Camino) :-
    prela(Actual, Siguiente),
    no_miembro(Siguiente, Visitados),
    cadena_segura_aux(Siguiente, B, [Siguiente | Visitados], Camino).

% cadena_segura(+A, ?B, ?Camino)
% Lectura declarativa: Camino es una cadena de prelaciones de A a B sin repetir materias, garantizando terminación incluso 
% ante ciclos.
cadena_segura(A, B, Camino) :-
    cadena_segura_aux(A, B, [A], Camino).
