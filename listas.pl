% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Renata
%  Carnet: 1810649
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)
% C es la codificación por longitud de corridas de L: cada secuencia de elementos iguales consecutivos en L corresponde a 
% un par Elem-N en C.
comprimir([], []).
comprimir([X | Xs], [X - N | Cs]) :-
    contar_iguales(X, [X | Xs], N, Resto),
    comprimir(Resto, Cs).
    
% contar_iguales(+Elem, +Lista, -N, -Resto)
% N es la cantidad de veces que Elem aparece consecutivamente al inicio de Lista, y Resto es la sublista que queda tras esa 
% corrida inicial.
contar_iguales(_, [], 0, []).
contar_iguales(X, [Y | Ys], 0, [Y | Ys]) :-
    X \= Y.
contar_iguales(X, [X | Xs], N, Resto) :-
    contar_iguales(X, Xs, N1, Resto),
    N is N1 + 1.

% expandir(+Comprimida, ?Lista)
% L es la lista obtenida al expandir cada par Elem-N de C repitiendo Elem exactamente N veces (con N > 0) y concatenando 
% las repeticiones en orden.
expandir([],[]).
expandir([Elem-N | Cs], Lista) :-
    N > 0,
    replicar(Elem, N, Cabeza),
    expandir(Cs, Cola),
    append(Cabeza, Cola, Lista).

% replicar(+Elem, +N, -Lista)
% Lista es una lista de longitud N formada únicamente por el elemento Elem repetido N veces (con N >= 0).
replicar(_, 0, []).
replicar(Elem, N, [Elem | Resto]) :-
   N > 0,
   N1 is N - 1,
   replicar(Elem, N1, Resto).
