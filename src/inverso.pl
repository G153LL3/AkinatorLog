
:- module(inverso, [
    jugar_inverso/0   
]).

:- use_module(herencia).
:- use_module(interaccion).
:- use_module(estadisticas).
:- use_module(library(random)).   
:- use_module(library(lists)).


max_fallos(3).


jugar_inverso :-
    elementos(Elementos),
    random_member(Secreto, Elementos),        
    max_fallos(MaxFallos),
    frase_actual(Frase),
    format("~nHe pensado en ~w. Adivinalo!~n", [Frase]),
    format("- Pregunta por una caracteristica o por un grupo~n"),
    format("  (escribe 'lista' para ver cuales hay).~n"),
    format("- Escribe el nombre del elemento para intentar adivinar~n"),
    format("  (maximo ~d fallos).~n", [MaxFallos]),
    format("- Escribe 'lista' para ver las opciones o 'rendirme'.~n~n"),
    ronda(Secreto, 0, 0, MaxFallos, Desenlace, Preguntas),
    format("Preguntas realizadas: ~d~n", [Preguntas]),
    registrar_partida(inverso, Desenlace, Preguntas).


ronda(Secreto, Preguntas, Fallos, Max, Desenlace, PreguntasFinal) :-
    leer_atomo("> ", Entrada),
    clasificar(Entrada, Secreto, Accion),
    reaccionar(Accion, Secreto, Preguntas, Fallos, Max, Desenlace, PreguntasFinal).


clasificar(Entrada, Secreto, Accion) :-
    (   Entrada == ''
    ->  Accion = nada
    ;   Entrada == lista
    ->  Accion = lista
    ;   Entrada == rendirme
    ->  Accion = rendirse
    ;   es_elemento(Entrada)                       
    ->  (   Entrada == Secreto
        ->  Accion = acierto
        ;   Accion = fallo
        )
    ;   interpretar_consulta(Entrada, Propiedad)   
    ->  (   propiedad(Secreto, Propiedad)          
        ->  Accion = respuesta(si)
        ;   Accion = respuesta(no)
        )
    ;   Accion = desconocida
    ).

interpretar_consulta(Entrada, Propiedad) :-
    todas_las_propiedades(Todas),
    (   memberchk(Entrada, Todas)
    ->  Propiedad = Entrada
    ;   es_un(_, Entrada)
    ->  Propiedad = es(Entrada)
    ).


reaccionar(acierto, Secreto, P, _F, _Max, ganada, P) :-
    format("Correcto! Era ~w.~n", [Secreto]).

reaccionar(rendirse, Secreto, P, _F, _Max, perdida, P) :-
    revelar(Secreto).

reaccionar(fallo, Secreto, P, F, Max, Desenlace, PFinal) :-
    F1 is F + 1,
    (   F1 >= Max
    ->  format("Ese no era. Has agotado tus intentos.~n"),
        revelar(Secreto),
        Desenlace = perdida,
        PFinal = P
    ;   Quedan is Max - F1,
        format("Ese no es. Te quedan ~d intento(s).~n", [Quedan]),
        ronda(Secreto, P, F1, Max, Desenlace, PFinal)
    ).

reaccionar(respuesta(R), Secreto, P, F, Max, Desenlace, PFinal) :-
    (   R == si
    ->  format("SI~n")
    ;   format("NO~n")
    ),
    P1 is P + 1,                                   
    ronda(Secreto, P1, F, Max, Desenlace, PFinal).

reaccionar(lista, Secreto, P, F, Max, Desenlace, PFinal) :-
    mostrar_lista,
    ronda(Secreto, P, F, Max, Desenlace, PFinal).

reaccionar(nada, Secreto, P, F, Max, Desenlace, PFinal) :-
    ronda(Secreto, P, F, Max, Desenlace, PFinal).

reaccionar(desconocida, Secreto, P, F, Max, Desenlace, PFinal) :-
    format("No conozco eso. Escribe 'lista' para ver las opciones.~n"),
    ronda(Secreto, P, F, Max, Desenlace, PFinal).


revelar(Secreto) :-
    propiedades_de(Secreto, Propiedades),
    format("Era ~w. Sus propiedades: ~w~n", [Secreto, Propiedades]).


mostrar_lista :-
    todas_las_propiedades(Todas),
    findall(P, (member(P, Todas), atom(P)), Caracteristicas),
    findall(G, member(es(G), Todas), Grupos),
    format("Caracteristicas: ~w~n", [Caracteristicas]),
    format("Grupos: ~w~n", [Grupos]).
