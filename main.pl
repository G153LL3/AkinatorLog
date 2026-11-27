
:- use_module('src/herencia').

:- use_module('src/filtrado').

:- use_module('src/interaccion').

:- use_module('src/aprendizaje').

:- use_module('src/juego').

:- consult('data/animales').

:- initialization(cargar_aprendido).