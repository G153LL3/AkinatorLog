
:- module(explicacion, [
    explicar_conclusion/2   
]).

:- use_module(herencia).
:- use_module(filtrado).      
:- use_module(interaccion).   


explicar_conclusion(Elemento, Historial) :-
    reverse(Historial, Cronologico),
    format("~nMi razonamiento sobre ~w:~n", [Elemento]),
    mostrar_jerarquia(Elemento),
    forall(member(Propiedad-Respuesta, Cronologico),
           explicar_respuesta(Elemento, Propiedad, Respuesta)).


mostrar_jerarquia(Elemento) :-
    findall(A, ancestro(Elemento, A), Ancestros),
    atomic_list_concat([Elemento | Ancestros], ' -> ', Cadena),
    format("  Jerarquia: ~w~n", [Cadena]).


explicar_respuesta(Elemento, Propiedad, Respuesta) :-
    texto_pregunta(Propiedad, Pregunta),
    etiqueta(Respuesta, Dicho),
    veredicto(Elemento, Propiedad, Respuesta, Veredicto),
    format("  ~w Dijiste ~w -> ~w~n", [Pregunta, Dicho, Veredicto]).

etiqueta(si,    'SI').
etiqueta(no,    'NO').
etiqueta(no_se, 'NO SE').


veredicto(Elemento, Propiedad, si, Texto) :-
    (   coincide(Elemento, Propiedad, si)
    ->  origen(Elemento, Propiedad, Origen),
        format(atom(Texto), "encaja (~w)", [Origen])
    ;   Texto = 'NO encaja (+1 punto)'
    ).
veredicto(Elemento, Propiedad, no, Texto) :-
    (   coincide(Elemento, Propiedad, no)
    ->  Texto = 'encaja (no la tiene)'
    ;   Texto = 'NO encaja (+1 punto)'
    ).
veredicto(_, _, no_se, 'no cuenta').


origen(Elemento, Propiedad, Texto) :-
    (   Propiedad = es(Grupo)
    ->  format(atom(Texto), "~w es del grupo ~w", [Elemento, Grupo])
    ;   tiene(Elemento, Propiedad)
    ->  Texto = 'propiedad propia'
    ;   ancestro(Elemento, Ancestro),
        tiene(Ancestro, Propiedad)
    ->  format(atom(Texto), "heredada de ~w", [Ancestro])
    ;   Texto = 'segun mi base de conocimiento'
    ).
