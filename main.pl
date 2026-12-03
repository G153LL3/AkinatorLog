
:- use_module('src/herencia').

:- use_module('src/filtrado').

:- use_module('src/interaccion').

:- use_module('src/persistencia').

:- use_module('src/categorias').

:- use_module('src/aprendizaje').

:- use_module('src/estadisticas').

:- use_module('src/explicacion').

:- use_module('src/juego').

:- use_module('src/inverso').

:- use_module('src/menu').


:- initialization(cargar_categoria(animales)).
:- initialization(cargar_estadisticas).