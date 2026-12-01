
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
    inicializar_candidatos(Todos, Candidatos),  
    tolerancia(Max),
    ciclo(Candidatos, [], Max, Resultado, Hechas),
    length(Hechas, NumPreguntas),
    concluir(Resultado),
    format("~nPreguntas realizadas: ~d~n", [NumPreguntas]).


ciclo([], Preguntadas, _Max, ninguno, Preguntadas).

ciclo([Pen-Elemento], Preguntadas, _Max, adivinado(Elemento, Pen), Preguntadas).

ciclo(Candidatos, Preguntadas, Max, Resultado, Final) :-
    Candidatos = [_, _ | _],
    elementos_de(Candidatos, Elementos),
    (   siguiente_pregunta(Elementos, Preguntadas, Propiedad)
    ->  preguntar(Propiedad, Respuesta),
        aplicar_respuesta(Candidatos, Propiedad, Respuesta, Max, Nuevos),
        informar_estado(Nuevos),
        ciclo(Nuevos, [Propiedad | Preguntadas], Max, Resultado, Final)
    ;   
        mejores_candidatos(Candidatos, Mejores),
        resolver_empate(Mejores, Resultado),
        Final = Preguntadas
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


concluir(adivinado(Elemento, Penalizacion)) :-
    format("~nCreo que es: ~w~n", [Elemento]),
    (   Penalizacion > 0
    ->  format("(Ojo: ~d respuesta(s) tuya(s) no encajaban con ~w; lo he tolerado.)~n",
               [Penalizacion, Elemento])
    ;   true
    ),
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
