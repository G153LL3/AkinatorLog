
:- module(persistencia, [
    anexar_termino/2,   
    leer_terminos/2     
]).


anexar_termino(Archivo, Termino) :-
    setup_call_cleanup(
        open(Archivo, append, Flujo),
        format(Flujo, "~q.~n", [Termino]),
        close(Flujo)
    ).


leer_terminos(Archivo, Terminos) :-
    (   exists_file(Archivo)
    ->  setup_call_cleanup(
            open(Archivo, read, Flujo),
            leer_flujo(Flujo, Terminos),
            close(Flujo)
        )
    ;   Terminos = []
    ).


leer_flujo(Flujo, Terminos) :-
    read_term(Flujo, Termino, []),
    (   Termino == end_of_file
    ->  Terminos = []
    ;   Terminos = [Termino | Resto],
        leer_flujo(Flujo, Resto)
    ).
