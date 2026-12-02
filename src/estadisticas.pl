
:- module(estadisticas, [
    registrar_partida/3,      
    mostrar_estadisticas/0,   
    cargar_estadisticas/0     
]).

:- use_module(persistencia).
:- use_module(library(apply)).
:- use_module(library(lists)).
:- use_module(library(pairs)).


:- dynamic partida/3.


archivo_estadisticas('data/aprendido_estadisticas.pl').


registrar_partida(Modo, Desenlace, NumPreguntas) :-
    Hecho = partida(Modo, Desenlace, NumPreguntas),
    assertz(Hecho),
    archivo_estadisticas(Archivo),
    anexar_termino(Archivo, Hecho).


cargar_estadisticas :-
    archivo_estadisticas(Archivo),
    leer_terminos(Archivo, Terminos),
    forall(member(Termino, Terminos), registrar_leida(Termino)).


registrar_leida(Termino) :-
    (   Termino = partida(_, _, _)
    ->  assertz(Termino)
    ;   true
    ).


mostrar_estadisticas :-
    format("~n=== Estadisticas ===~n"),
    mostrar_modo(adivinador, "Yo adivino tu animal (ganada = yo acerte)"),
    mostrar_modo(inverso,    "Tu adivinas el mio (ganada = tu acertaste)").


mostrar_modo(Modo, Titulo) :-
    resumen(Modo, Total, Ganadas, Perdidas, Media),
    format("~w~n", [Titulo]),
    (   Total =:= 0
    ->  format("  Aun no hay partidas.~n")
    ;   format("  Partidas: ~d | Ganadas: ~d | Perdidas: ~d~n",
               [Total, Ganadas, Perdidas]),
        format("  Promedio de preguntas por partida: ~1f~n", [Media])
    ).


resumen(Modo, Total, Ganadas, Perdidas, Media) :-
    findall(Desenlace-N, partida(Modo, Desenlace, N), Pares),
    length(Pares, Total),
    include(es_ganada, Pares, ListaGanadas),
    length(ListaGanadas, Ganadas),
    Perdidas is Total - Ganadas,
    pairs_values(Pares, Preguntas),
    sum_list(Preguntas, Suma),
    (   Total > 0
    ->  Media is Suma / Total
    ;   Media = 0
    ).


es_ganada(ganada-_).
