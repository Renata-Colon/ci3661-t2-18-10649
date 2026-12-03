% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Renata Colón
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
% Modos de uso:
%   (?, ?) / (+, +) / (+, -) / (-, +): A y B pueden estar instanciados o ser variables libres en cualquiera de sus 
% posiciones.
% Lectura declarativa: A prela a B (directa o indirectamente) si existe una prelación directa de A a B, o si existe una 
% materia C tal que C prela a B y A prela directamente a C.
prelacion_total(A, B) :-
    prela(A, B).
prelacion_total(A, B) :-
    prela(A, C),
    prelacion_total(C, B).
    

% cadena(?A, ?B, ?Camino)
% Modos de uso:
%   (?, ?, ?), (+, +, -), (+, -, -), (-, +, -), (+, +, +): A, B y Camino admiten argumentos instanciados o libres 
% (típicamente A y B dados y Camino como salida o verificación).
% Lectura declarativa: Camino es la secuencia ordenada de materias desde A hasta B donde cada materia es prelación directa
% de la siguiente.
cadena(A, B, [A, B]) :-
    prela(A, B).
cadena(A, B, [A | Resto]) :-
    prela(A, C),
    cadena(C, B, Resto).

% no_miembro(+X, +Lista)
% Modos de uso:
%   (+, +): X y Lista deben estar instanciados al llamar al predicado (en particular, Lista debe ser una lista conocida).
% Lectura declarativa: El átomo X no aparece como elemento en Lista.
no_miembro(_, []).
no_miembro(X, [Cabeza | Cola]) :-
    X \= Cabeza,
    no_miembro(X, Cola).

% cadena_segura_aux(+Actual, +B, +Visitados, -Camino)
% Modos de uso:
%   (+, +, +, -): Actual, B y Visitados entran instanciados y Camino se unifica como resultado (o se verifica al unificar).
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
% Modos de uso:
%   (+, ?, ?): A debe estar instanciado como materia inicial; B y Camino pueden ir instanciados o como variables libres.
% Lectura declarativa: Camino es una cadena de prelaciones de A a B sin repetir materias, garantizando terminación incluso 
% ante ciclos.
cadena_segura(A, B, Camino) :-
    cadena_segura_aux(A, B, [A], Camino).
