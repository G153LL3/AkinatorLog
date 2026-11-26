
:- module(filtrado, [
    filtrar/4,            
    es_pregunta_util/2,   
    siguiente_pregunta/3  
]).

:- use_module(herencia).
:- use_module(library(apply)).
:- use_module(library(lists)).

tiene_propiedad(P, E) :-
    propiedad(E, P).


filtrar(Candidatos, Propiedad, si, Nuevos) :-
    include(tiene_propiedad(Propiedad), Candidatos, Nuevos).
filtrar(Candidatos, Propiedad, no, Nuevos) :-
    exclude(tiene_propiedad(Propiedad), Candidatos, Nuevos).
filtrar(Candidatos, _Propiedad, no_se, Candidatos).


es_pregunta_util(Candidatos, Propiedad) :-
    include(tiene_propiedad(Propiedad), Candidatos, Con),
    Con \== [],          
    Con \== Candidatos.  


siguiente_pregunta(Candidatos, Preguntadas, Propiedad) :-
    todas_las_propiedades(Todas),
    once((
        member(Propiedad, Todas),
        \+ memberchk(Propiedad, Preguntadas),
        es_pregunta_util(Candidatos, Propiedad)
    )).
