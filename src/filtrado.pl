
:- module(filtrado, [
    filtrar/4,            
    es_pregunta_util/2,
    puntuacion_pregunta/3,      
    siguiente_pregunta/3,
    inicializar_candidatos/2, 
    aplicar_respuesta/5,   
    elementos_de/2,        
    mejores_candidatos/2,
    coincide/3
]).

:- use_module(herencia).
:- use_module(library(apply)).
:- use_module(library(lists)).
:- use_module(library(pairs)).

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


puntuacion_pregunta(Candidatos, Propiedad, Desbalance) :-
    include(tiene_propiedad(Propiedad), Candidatos, Con),
    length(Con, CuantosSi),            
    length(Candidatos, Total),         
    CuantosNo is Total - CuantosSi,    
    Desbalance is abs(CuantosSi - CuantosNo).


siguiente_pregunta(Candidatos, Preguntadas, Propiedad) :-
    todas_las_propiedades(Todas),
    findall(Desbalance-P,
            (   member(P, Todas),
                \+ memberchk(P, Preguntadas),
                es_pregunta_util(Candidatos, P),
                puntuacion_pregunta(Candidatos, P, Desbalance)
            ),
            Pares),
    Pares \== [],                          
    keysort(Pares, [_-Propiedad | _]).     


inicializar_candidatos(Elementos, Candidatos) :-
    findall(0-E, member(E, Elementos), Candidatos).


aplicar_respuesta(Candidatos, _Propiedad, no_se, _Max, Candidatos).
aplicar_respuesta(Candidatos, Propiedad, Respuesta, Max, Nuevos) :-
    Respuesta \== no_se,
    findall(Nueva-E,
            (   member(Actual-E, Candidatos),
                penalizar(E, Propiedad, Respuesta, Actual, Nueva),
                Nueva =< Max            
            ),
            Nuevos).


penalizar(E, Propiedad, Respuesta, Actual, Nueva) :-
    (   coincide(E, Propiedad, Respuesta)
    ->  Nueva = Actual
    ;   Nueva is Actual + 1
    ).


coincide(E, Propiedad, si) :-
    propiedad(E, Propiedad).
coincide(E, Propiedad, no) :-
    \+ propiedad(E, Propiedad).


elementos_de(Candidatos, Elementos) :-
    pairs_values(Candidatos, Elementos).


mejores_candidatos(Candidatos, Mejores) :-
    pairs_keys(Candidatos, Penalizaciones),
    min_list(Penalizaciones, Minima),
    include(tiene_penalizacion(Minima), Candidatos, Mejores).


tiene_penalizacion(Pen, Pen-_).
