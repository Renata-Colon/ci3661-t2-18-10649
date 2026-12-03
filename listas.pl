% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Renata Colón
%  Carnet: 1810649
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)
% Modos de uso:
%   (+, ?), (+, +): Lista debe estar instanciada como lista conocida; Comprimida puede ir como variable libre para obtener 
% el resultado o instanciada para verificar.
% Lectura declarativa: Comprimida es la codificación por longitud de corridas de Lista, cada secuencia de elementos iguales consecutivos en Lista corresponde a un par Elem-N (Elem es X en el codigo) en Comprimida.
comprimir([], []).
comprimir([X | Xs], [X - N | Cs]) :-
    contar_iguales(X, [X | Xs], N, Resto),
    comprimir(Resto, Cs).
    
% contar_iguales(+Elem, +Lista, -N, -Resto)
% Modos de uso:
%   (+, +, -, -): Elem y Lista deben estar instanciados; N y Resto se unifican como salidas (o se verifican al unificar).
% Lectura declarativa: N es la cantidad de veces que Elem aparece consecutivamente al inicio de Lista, y Resto es la sublista que queda tras esa corrida inicial.
contar_iguales(_, [], 0, []).
contar_iguales(X, [Y | Ys], 0, [Y | Ys]) :-
    X \= Y.
contar_iguales(X, [X | Xs], N, Resto) :-
    contar_iguales(X, Xs, N1, Resto),
    N is N1 + 1.

% expandir(+Comprimida, ?Lista)
% Modos de uso:
%   (+, ?), (+, +): Comprimida debe estar instanciada como lista de pares Elem-N; Lista puede ir como variable libre para generarse o instanciada para verificarse.
% Lectura declarativa: Lista es obtenida al expandir cada par Elem-N de Comprimida repitiendo Elem exactamente N veces (con N >  0) y concatenando las repeticiones en orden.
expandir([],[]).
expandir([Elem-N | Cs], Lista) :-
    N > 0,
    replicar(Elem, N, Cabeza),
    expandir(Cs, Cola),
    append(Cabeza, Cola, Lista).

% replicar(+Elem, +N, -Lista)
% Modos de uso:
%   (+, +, -): Elem y N deben estar instanciados (con N entero >= 0 al evaluar N > 0 o el caso base 0); Lista sale 
% instanciada.
% Lectura declarativa: Lista es una lista de longitud N formada únicamente por el elemento Elem repetido N veces (con N >= 
% 0).
replicar(_, 0, []).
replicar(Elem, N, [Elem | Resto]) :-
   N > 0,
   N1 is N - 1,
   replicar(Elem, N1, Resto).
