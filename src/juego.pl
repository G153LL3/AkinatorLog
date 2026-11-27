
:- module(juego, [
    jugar/0   
]).

:- use_module(herencia).
:- use_module(filtrado).
:- use_module(interaccion).
:- use_module(aprendizaje).

tolerancia(1).


jugar :-
    format("~n=== AkinatorLog ===~n"),
    format("Piensa en un animal. Responde: s (si), n (no) o ns (no se).~n~n"),
    elementos(Todos),                      
    ciclo(Todos, [], Resultado, Hechas),   
    length(Hechas, NumPreguntas),
    concluir(Resultado),
    format("~nPreguntas realizadas: ~d~n", [NumPreguntas]).


ciclo([], Preguntadas, ninguno, Preguntadas).

ciclo([Unico], Preguntadas, adivinado(Unico), Preguntadas).

ciclo(Candidatos, Preguntadas, Resultado, Final) :-
    Candidatos = [_, _ | _],
    (   siguiente_pregunta(Candidatos, Preguntadas, Propiedad)
    ->  preguntar(Propiedad, Respuesta),
        filtrar(Candidatos, Propiedad, Respuesta, Nuevos),
        length(Nuevos, Quedan),
        format("   -> Quedan ~d candidato(s).~n", [Quedan]),
        ciclo(Nuevos, [Propiedad | Preguntadas], Resultado, Final)
    ;   Resultado = indeciso(Candidatos),
        Final = Preguntadas
    ).


concluir(adivinado(Elemento)) :-
    format("~nCreo que es: ~w~n", [Elemento]),
    (   confirmar("¿Acerte?")
    ->  format("Genial! Una mas para mi.~n")
    ;   format("Vaya, me equivoque. Voy a aprender de esto.~n"),
        aprender
    ).
concluir(ninguno) :-
    format("~nNo conozco ningun animal que encaje con tus respuestas.~n"),
    aprender.
concluir(indeciso(Candidatos)) :-
    format("~nNo puedo distinguir entre: ~w~n", [Candidatos]),
    format("Ayudame a diferenciarlos.~n"),
    aprender.


aprender :-
    leer_atomo("En que animal pensabas? (sin tildes): ", Nombre),
    (   Nombre == ''
    ->  format("No escribiste nada; no aprendo nada esta vez.~n")
    ;   es_un(_, Nombre)                    
    ->  format("~w es un grupo, no un animal concreto. Intenta otra vez.~n", [Nombre]),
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
