
:- module(categorias, [
    categoria/5,            
    lista_categorias/1,     
    cargar_categoria/1,     
    categoria_activa/1,     
    nombre_activa/1,        
    raiz/1,                 
    frase_actual/1,         
    archivo_aprendido/1     
]).

:- use_module(persistencia).
:- use_module(library(lists)).


:- dynamic user:es_un/2.
:- dynamic user:tiene/2.

:- dynamic actual/1.


categoria(animales,  'Animales',  animal,   'un animal',
          'data/animales.pl').
categoria(frutas,    'Frutas',    fruta,    'una fruta',
          'data/frutas.pl').
categoria(paises,    'Paises',    pais,     'un pais',
          'data/paises.pl').
categoria(peliculas, 'Peliculas', pelicula, 'una pelicula',
          'data/peliculas.pl').


lista_categorias(Lista) :-
    findall(Id-Nombre, categoria(Id, Nombre, _, _, _), Lista).


ruta_aprendido(Id, Archivo) :-
    atomic_list_concat(['data/aprendido_', Id, '.pl'], Archivo).


cargar_categoria(Id) :-
    categoria(Id, _, _, _, ArchivoDatos),
    ruta_aprendido(Id, ArchivoAprendido),
    retractall(user:es_un(_, _)),
    retractall(user:tiene(_, _)),
    cargar_hechos(ArchivoDatos),
    cargar_hechos(ArchivoAprendido),
    retractall(actual(_)),
    assertz(actual(Id)).


cargar_hechos(Archivo) :-
    leer_terminos(Archivo, Terminos),
    forall(member(Termino, Terminos), registrar_hecho(Termino)).


registrar_hecho(Termino) :-
    (   hecho_valido(Termino)
    ->  assertz(user:Termino)
    ;   true
    ).

hecho_valido(es_un(_, _)).
hecho_valido(tiene(_, _)).


categoria_activa(Id) :-
    actual(Id).

nombre_activa(Nombre) :-
    actual(Id),
    categoria(Id, Nombre, _, _, _).

raiz(Raiz) :-
    actual(Id),
    categoria(Id, _, Raiz, _, _).

frase_actual(Frase) :-
    actual(Id),
    categoria(Id, _, _, Frase, _).

archivo_aprendido(Archivo) :-
    actual(Id),
    ruta_aprendido(Id, Archivo).
