
:- module(menu, [
    menu/0   
]).

:- use_module(interaccion).
:- use_module(categorias).
:- use_module(juego).
:- use_module(inverso).
:- use_module(estadisticas).
:- use_module(library(lists)).


menu :-
    nombre_activa(Nombre),
    format("~n=== AkinatorLog === (Categoria: ~w)~n", [Nombre]),
    format("1. Yo adivino lo que piensas~n"),
    format("2. Tu adivinas lo que pienso (modo inverso)~n"),
    format("3. Cambiar de categoria~n"),
    format("4. Ver estadisticas~n"),
    format("0. Salir~n"),
    leer_atomo("Elige una opcion: ", Opcion),
    (   Opcion == '1'
    ->  jugar,
        menu
    ;   Opcion == '2'
    ->  jugar_inverso,
        menu
    ;   Opcion == '3'
    ->  cambiar_categoria,
        menu
    ;   Opcion == '4'
    ->  mostrar_estadisticas,
        menu
    ;   Opcion == '0'
    ->  format("Hasta pronto!~n")
    ;   format("Opcion no valida.~n"),
        menu
    ).


cambiar_categoria :-
    lista_categorias(Lista),
    format("~nCategorias:~n"),
    forall(nth1(Indice, Lista, _-Nombre),
           format("  ~d. ~w~n", [Indice, Nombre])),
    leer_atomo("Elige una categoria (numero): ", Entrada),
    (   atom_number(Entrada, N),
        N >= 1,
        nth1(N, Lista, Id-_)
    ->  cargar_categoria(Id),
        nombre_activa(Nombre),
        format("Categoria cambiada a ~w.~n", [Nombre])
    ;   format("Categoria no valida.~n")
    ).
