
:- module(menu, [
    menu/0   
]).

:- use_module(interaccion).
:- use_module(juego).
:- use_module(inverso).
:- use_module(estadisticas).

menu :-
    format("~n=== AkinatorLog ===~n"),
    format("1. Yo adivino tu animal~n"),
    format("2. Tu adivinas el mio (modo inverso)~n"),
    format("3. Ver estadisticas~n"),
    format("0. Salir~n"),
    leer_atomo("Elige una opcion: ", Opcion),
    (   Opcion == '1'
    ->  jugar,
        menu
    ;   Opcion == '2'
    ->  jugar_inverso,
        menu
    ;   Opcion == '3'
    ->  mostrar_estadisticas,
        menu
    ;   Opcion == '0'
    ->  format("Hasta pronto!~n")
    ;   format("Opcion no valida.~n"),
        menu
    ).
