
:- module(aprendizaje, [
    agregar_elemento/2,  
    agregar_propiedad/2,  
    es_distinguible/1 
]).

:- use_module(herencia).
:- use_module(persistencia).
:- use_module(categorias).    


agregar_hecho(Hecho) :-
    (   call(user:Hecho)              
    ->  true                          
    ;   assertz(user:Hecho),          
        guardar_hecho(Hecho)          
    ).


agregar_elemento(Nombre, Grupo) :-
    agregar_hecho(es_un(Nombre, Grupo)),
    raiz(Raiz),
    (   Grupo \== Raiz,
        \+ user:es_un(Grupo, _)       
    ->  agregar_hecho(es_un(Grupo, Raiz))
    ;   true
    ).


agregar_propiedad(Elemento, Propiedad) :-
    agregar_hecho(tiene(Elemento, Propiedad)).


es_distinguible(Elemento) :-
    propiedades_de(Elemento, Propiedades),
    \+ (   es_elemento(Otro),
           Otro \== Elemento,
           propiedades_de(Otro, Propiedades)   
       ).


guardar_hecho(Hecho) :-
    archivo_aprendido(Archivo),
    anexar_termino(Archivo, Hecho).
