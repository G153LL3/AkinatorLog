
:- module(interaccion, [
    preguntar/2,       
    texto_pregunta/2,
    leer_atomo/2,      
    confirmar/1    

]).

:- use_module(library(readutil)). 


preguntar(Propiedad, Respuesta) :-
    texto_pregunta(Propiedad, Texto),
    format("~w (s/n/ns): ", [Texto]),
    flush_output,                 
    leer_respuesta(Respuesta).


leer_respuesta(Respuesta) :-
    read_line_to_string(user_input, Linea),
    (   Linea == end_of_file         
    ->  Respuesta = no_se
    ;   interpretar(Linea, Interpretada)
    ->  Respuesta = Interpretada
    ;   format("Respuesta no valida. Escribe s, n o ns: "),
        flush_output,
        leer_respuesta(Respuesta)    
    ).


interpretar(Texto, Respuesta) :-
    string_lower(Texto, Minusculas),
    normalize_space(string(Limpio), Minusculas),
    equivalente(Limpio, Respuesta).


equivalente("s",     si).
equivalente("si",    si).
equivalente("sí",    si).
equivalente("n",     no).
equivalente("no",    no).
equivalente("ns",    no_se).
equivalente("no se", no_se).
equivalente("no sé", no_se).


texto_pregunta(es(Grupo), Texto) :-
    con_espacios(Grupo, Legible),
    format(string(Texto), "¿Es del grupo «~w»?", [Legible]).
texto_pregunta(Propiedad, Texto) :-
    Propiedad \= es(_),           
    con_espacios(Propiedad, Legible),
    format(string(Texto), "¿Se cumple que «~w»?", [Legible]).


con_espacios(Atomo, Frase) :-
    atomic_list_concat(Partes, '_', Atomo),  
    atomic_list_concat(Partes, ' ', Frase).  


leer_atomo(Mensaje, Atomo) :-
    format("~w", [Mensaje]),
    flush_output,
    read_line_to_string(user_input, Linea),
    Linea \== end_of_file,
    string_lower(Linea, Minusculas),
    normalize_space(string(Limpia), Minusculas),
    split_string(Limpia, " ", "", Partes),   
    atomic_list_concat(Partes, '_', Atomo).  


confirmar(Mensaje) :-
    format("~w (s/n): ", [Mensaje]),
    flush_output,
    leer_respuesta(Respuesta),
    Respuesta == si.

