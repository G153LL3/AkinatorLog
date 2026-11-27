
:- module(aprendizaje, [
    agregar_elemento/2,  
    agregar_propiedad/2,  
    es_distinguible/1,    
    cargar_aprendido/0    
]).

:- use_module(herencia).

archivo_aprendido('data/aprendido_animales.pl').


agregar_hecho(Hecho) :-
    (   call(user:Hecho)              
    ->  true                          
    ;   assertz(user:Hecho),          
        guardar_hecho(Hecho)          
    ).


agregar_elemento(Nombre, Grupo) :-
    agregar_hecho(es_un(Nombre, Grupo)),
    (   Grupo \== animal,
        \+ user:es_un(Grupo, _)       
    ->  agregar_hecho(es_un(Grupo, animal))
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
    setup_call_cleanup(
        open(Archivo, append, Flujo),
        format(Flujo, "~q.~n", [Hecho]),
        close(Flujo)
    ).


cargar_aprendido :-
    archivo_aprendido(Archivo),
    (   exists_file(Archivo)
    ->  setup_call_cleanup(
            open(Archivo, read, Flujo),
            leer_hechos(Flujo),
            close(Flujo)
        )
    ;   true                          
    ).


leer_hechos(Flujo) :-
    read_term(Flujo, Termino, []),
    (   Termino == end_of_file
    ->  true
    ;   registrar(Termino),
        leer_hechos(Flujo)
    ).


registrar(Termino) :-
    (   hecho_valido(Termino)
    ->  assertz(user:Termino)
    ;   true
    ).

hecho_valido(es_un(_, _)).
hecho_valido(tiene(_, _)).
