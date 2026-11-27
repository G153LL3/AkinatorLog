
:- module(herencia, [
    ancestro/2,            
    es_elemento/1,         
    elementos/1,           
    propiedad/2,           
    propiedades_de/2,      
    todas_las_propiedades/1,
    grupos_directos/1      
]).


ancestro(X, A) :-
    es_un(X, A).
ancestro(X, A) :-
    es_un(X, Y),
    ancestro(Y, A).


es_elemento(E) :-
    es_un(E, _),
    \+ es_un(_, E).


elementos(Lista) :-
    findall(E, es_elemento(E), SinOrdenar),
    sort(SinOrdenar, Lista).


propiedad(E, es(A)) :-
    ancestro(E, A).
propiedad(E, P) :-
    tiene(E, P).
propiedad(E, P) :-
    ancestro(E, A),
    tiene(A, P).


propiedades_de(E, Lista) :-
    findall(P, propiedad(E, P), SinOrdenar),
    sort(SinOrdenar, Lista).


todas_las_propiedades(Lista) :-
    findall(P, (es_elemento(E), propiedad(E, P)), SinOrdenar),
    sort(SinOrdenar, Lista).


grupos_directos(Lista) :-
    findall(G, (es_elemento(E), es_un(E, G)), SinOrdenar),
    sort(SinOrdenar, Lista).