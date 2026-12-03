
:- module(estadisticas, [
    registrar_partida/3,      
    mostrar_estadisticas/0,   
    cargar_estadisticas/0     
]).

:- use_module(persistencia).
:- use_module(library(apply)).
:- use_module(library(lists)).
:- use_module(library(pairs)).


:- dynamic partida/4.


archivo_estadisticas('data/aprendido_estadisticas.pl').


registrar_partida(Modo, Desenlace, NumPreguntas) :-
    categoria_activa(Categoria),
    Hecho = partida(Categoria, Modo, Desenlace, NumPreguntas),
    assertz(Hecho),
    archivo_estadisticas(Archivo),
    anexar_termino(Archivo, Hecho).


cargar_estadisticas :-
    archivo_estadisticas(Archivo),
    leer_terminos(Archivo, Terminos),
    forall(member(Termino, Terminos), registrar_leida(Termino)).


registrar_leida(Termino) :-
    (   Termino = partida(_, _, _, _)
    ->  assertz(Termino)
    ;   Termino = partida(Modo, Desenlace, N)
    ->  assertz(partida(animales, Modo, Desenlace, N))
    ;   true
    ).


mostrar_estadisticas :-
    format("~n=== Estadisticas ===~n"),
    forall(categoria(Id, Nombre, _, _, _),
           mostrar_categoria(Id, Nombre)).


mostrar_categoria(Id, Nombre) :-
    format("~n[~w]~n", [Nombre]),
    mostrar_modo(Id, adivinador, "Yo adivino (ganada = yo acerte)"),
    mostrar_modo(Id, inverso,    "Tu adivinas (ganada = tu acertaste)").


mostrar_modo(Categoria, Modo, Titulo) :-
    resumen(Categoria, Modo, Total, Ganadas, Perdidas, Media),
    format("~w~n", [Titulo]),
    (   Total =:= 0
    ->  format("  Aun no hay partidas.~n")
    ;   format("  Partidas: ~d | Ganadas: ~d | Perdidas: ~d~n",
               [Total, Ganadas, Perdidas]),
        format("  Promedio de preguntas por partida: ~1f~n", [Media])
    ).


resumen(Categoria, Modo, Total, Ganadas, Perdidas, Media) :-
    findall(Desenlace-N, partida(Categoria, Modo, Desenlace, N), Pares),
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
