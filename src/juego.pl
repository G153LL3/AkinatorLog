
:- module(juego, [
    jugar/0   
]).

:- use_module(herencia).
:- use_module(filtrado).
:- use_module(interaccion).


jugar :-
    format("~n=== AkinatorLog ===~n"),
    format("Piensa en un animal. Responde: s (si), n (no) o ns (no se).~n~n"),
    elementos(Todos),                    
    ciclo(Todos, [], Resultado, Hechas),
    mostrar_resultado(Resultado),
    length(Hechas, NumPreguntas),
    format("Preguntas realizadas: ~d~n", [NumPreguntas]).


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


mostrar_resultado(adivinado(Elemento)) :-
    format("~nCreo que es: ~w~n", [Elemento]).
mostrar_resultado(ninguno) :-
    format("~nNo conozco ningun animal que encaje con tus respuestas.~n").
mostrar_resultado(indeciso(Candidatos)) :-
    format("~nNo puedo distinguir entre: ~w~n", [Candidatos]).
