
:- module(juego, [
    jugar/0   
]).

:- use_module(herencia).
:- use_module(filtrado).
:- use_module(interaccion).
:- use_module(aprendizaje).
:- use_module(explicacion).
:- use_module(estadisticas).
:- use_module(library(pairs)). 


tolerancia(1).


jugar :-
    frase_actual(Frase),
    format("~nPiensa en ~w. Responde: s (si), n (no) o ns (no se).~n~n", [Frase]),
    elementos(Todos),
    inicializar_candidatos(Todos, Candidatos),  
    tolerancia(Max),
    ciclo(Candidatos, [], Max, Resultado, Historial),
    length(Historial, NumPreguntas),
    concluir(Resultado, Historial, Desenlace),
    registrar_partida(adivinador, Desenlace, NumPreguntas),
    format("~nPreguntas realizadas: ~d~n", [NumPreguntas]).


ciclo([], Historial, _Max, ninguno, Historial).

ciclo([Pen-Elemento], Historial, _Max, adivinado(Elemento, Pen), Historial).

ciclo(Candidatos, Historial, Max, Resultado, HistorialFinal) :-
    Candidatos = [_, _ | _],
    elementos_de(Candidatos, Elementos),
    pairs_keys(Historial, Preguntadas),          
    (   siguiente_pregunta(Elementos, Preguntadas, Propiedad)
    ->  preguntar(Propiedad, Respuesta),
        aplicar_respuesta(Candidatos, Propiedad, Respuesta, Max, Nuevos),
        informar_estado(Nuevos),
        ciclo(Nuevos, [Propiedad-Respuesta | Historial], Max,
              Resultado, HistorialFinal)
    ;   
        mejores_candidatos(Candidatos, Mejores),
        resolver_empate(Mejores, Resultado),
        HistorialFinal = Historial
    ).


resolver_empate([Pen-Elemento], adivinado(Elemento, Pen)).
resolver_empate(Mejores, indeciso(Elementos)) :-
    Mejores = [_, _ | _],
    elementos_de(Mejores, Elementos).


informar_estado(Candidatos) :-
    length(Candidatos, Quedan),
    include(con_penalizacion, Candidatos, ConErrores),
    length(ConErrores, NumErrores),
    format("   -> Quedan ~d candidato(s) (~d con alguna respuesta que no encaja).~n",
           [Quedan, NumErrores]).


con_penalizacion(Pen-_) :-
    Pen > 0.


concluir(adivinado(Elemento, Penalizacion), Historial, Desenlace) :-
    format("~nCreo que es: ~w~n", [Elemento]),
    (   Penalizacion > 0
    ->  format("(Ojo: ~d respuesta(s) tuya(s) no encajaban con ~w; lo he tolerado.)~n",
               [Penalizacion, Elemento])
    ;   true
    ),
    (   confirmar("¿Quieres ver mi razonamiento?")
    ->  explicar_conclusion(Elemento, Historial)
    ;   true
    ),
    (   confirmar("¿Acerte?")
    ->  format("Genial! Una mas para mi.~n"),
        Desenlace = ganada
    ;   format("Vaya, me equivoque. Voy a aprender de esto.~n"),
        aprender,
        Desenlace = perdida
    ).
concluir(ninguno, _Historial, perdida) :-
    format("~nNo conozco nada que encaje con tus respuestas.~n"),
    aprender.
concluir(indeciso(Candidatos), _Historial, perdida) :-
    format("~nNo puedo distinguir entre: ~w~n", [Candidatos]),
    format("Ayudame a diferenciarlos.~n"),
    aprender.


aprender :-
    raiz(Raiz),
    format(atom(Pregunta), "En que ~w pensabas? (sin tildes): ", [Raiz]),
    leer_atomo(Pregunta, Nombre),
    (   Nombre == ''
    ->  format("No escribiste nada; no aprendo nada esta vez.~n")
    ;   es_un(_, Nombre)                    
    ->  format("~w es un grupo, no un elemento concreto. Intenta otra vez.~n", [Nombre]),
        aprender
    ;   es_elemento(Nombre)
    ->  format("Ya conocia ~w, pero me faltaba informacion sobre el.~n", [Nombre]),
        completar_propiedades(Nombre, 0),
        format("Gracias! Ahora conozco mejor a ~w.~n", [Nombre])
    ;   aprender_nuevo(Nombre)
    ).


aprender_nuevo(Nombre) :-
    pedir_grupo(Grupo),
    agregar_elemento(Nombre, Grupo),
    completar_propiedades(Nombre, 0),
    format("Gracias! He aprendido sobre ~w.~n", [Nombre]).


pedir_grupo(Grupo) :-
    grupos_directos(Grupos),
    format("Grupos que conozco: ~w~n", [Grupos]),
    leer_atomo("A que grupo pertenece? (uno de la lista o uno nuevo): ", G),
    (   G \== '',
        \+ es_elemento(G)
    ->  Grupo = G
    ;   format("Ese grupo no es valido.~n"),
        pedir_grupo(Grupo)
    ).


completar_propiedades(Nombre, Cuantas) :-
    format(atom(Mensaje),
           "Dime una caracteristica de ~w (Enter para terminar): ", [Nombre]),
    leer_atomo(Mensaje, Propiedad),
    (   Propiedad == ''
    ->  (   Cuantas > 0,
            es_distinguible(Nombre)
        ->  true
        ;   format("Necesito al menos una caracteristica que lo distinga de los demas.~n"),
            completar_propiedades(Nombre, Cuantas)
        )
    ;   agregar_propiedad(Nombre, Propiedad),
        Cuantas1 is Cuantas + 1,
        completar_propiedades(Nombre, Cuantas1)
    ).
