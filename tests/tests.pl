
:- use_module(library(plunit)).

:- use_module('../src/herencia').
:- use_module('../src/filtrado').
:- use_module('../src/persistencia').
:- use_module('../src/categorias').
:- use_module('../src/aprendizaje').
:- use_module('../src/interaccion').

fixture :-
    retractall(user:es_un(_, _)),
    retractall(user:tiene(_, _)),
    forall(member(Hecho,
                  [ es_un(perro, mamifero),
                    es_un(gato, mamifero),
                    es_un(aguila, ave),
                    es_un(mamifero, vertebrado),
                    es_un(ave, vertebrado),
                    es_un(vertebrado, animal),
                    tiene(vertebrado, tiene_columna),
                    tiene(mamifero, amamanta),
                    tiene(ave, tiene_plumas),
                    tiene(perro, ladra),
                    tiene(gato, maulla),
                    tiene(aguila, vuela)
                  ]),
           assertz(user:Hecho)).


:- begin_tests(herencia, [setup(fixture)]).

test(ancestro_directo, [nondet]) :-
    ancestro(perro, mamifero).

test(ancestro_transitivo, [nondet]) :-
    ancestro(perro, animal).

test(ancestro_inexistente, [fail]) :-
    ancestro(perro, ave).

test(elementos_son_las_hojas, [true(L == [aguila, gato, perro])]) :-
    elementos(L).

test(hoja_es_elemento, [nondet]) :-
    es_elemento(perro).

test(grupo_no_es_elemento, [fail]) :-
    es_elemento(mamifero).

test(propiedad_propia, [nondet]) :-
    propiedad(perro, ladra).

test(propiedad_heredada_un_nivel, [nondet]) :-
    propiedad(perro, amamanta).

test(propiedad_heredada_dos_niveles, [nondet]) :-
    propiedad(perro, tiene_columna).

test(pertenencia_a_grupo, [nondet]) :-
    propiedad(perro, es(vertebrado)).

test(propiedad_de_otro_elemento, [fail]) :-
    propiedad(perro, maulla).

test(propiedades_completas,
     [true(L == [amamanta, ladra, tiene_columna,
                 es(animal), es(mamifero), es(vertebrado)])]) :-
    propiedades_de(perro, L).

test(grupos_directos, [true(G == [ave, mamifero])]) :-
    grupos_directos(G).

:- end_tests(herencia).


:- begin_tests(filtrado, [setup(fixture)]).

test(filtrar_si, [true(R == [gato, perro])]) :-
    elementos(T),
    filtrar(T, es(mamifero), si, R).

test(filtrar_no, [true(R == [aguila])]) :-
    elementos(T),
    filtrar(T, es(mamifero), no, R).

test(filtrar_no_se_no_descarta_a_nadie) :-
    elementos(T),
    filtrar(T, es(mamifero), no_se, R),
    R == T.

test(pregunta_util, [nondet]) :-
    elementos(T),
    es_pregunta_util(T, es(mamifero)).

test(pregunta_inutil_todos_la_cumplen, [fail]) :-
    elementos(T),
    es_pregunta_util(T, tiene_columna).

test(pregunta_inutil_tras_saber_el_grupo, [fail]) :-
    
    es_pregunta_util([perro, gato], es(vertebrado)).

test(desbalance, [true(D == 1)]) :-
    elementos(T),
    puntuacion_pregunta(T, es(mamifero), D).      

test(siguiente_pregunta_por_balance_y_orden, [true(P == amamanta)]) :-
    elementos(T),
    siguiente_pregunta(T, [], P).

test(siguiente_pregunta_no_repite, [true(P == ladra)]) :-
    elementos(T),
    siguiente_pregunta(T, [amamanta], P).

test(sin_pregunta_util_falla, [fail]) :-
    siguiente_pregunta([perro], [], _).

test(coincide_si, [nondet]) :-
    coincide(perro, ladra, si).

test(coincide_no, [nondet]) :-
    coincide(perro, maulla, no).

test(no_coincide, [fail]) :-
    coincide(perro, maulla, si).


test(inicializar_candidatos,
     [true(C == [0-aguila, 0-gato, 0-perro])]) :-
    elementos(T),
    inicializar_candidatos(T, C).

test(tolerancia_1_penaliza_pero_conserva,
     [true(N == [1-aguila, 0-gato, 0-perro])]) :-
    elementos(T),
    inicializar_candidatos(T, C),
    aplicar_respuesta(C, es(mamifero), si, 1, N).

test(tolerancia_0_es_modo_estricto, [true(N == [0-gato, 0-perro])]) :-
    elementos(T),
    inicializar_candidatos(T, C),
    aplicar_respuesta(C, es(mamifero), si, 0, N).

test(no_se_no_cambia_nada) :-
    elementos(T),
    inicializar_candidatos(T, C),
    aplicar_respuesta(C, es(mamifero), no_se, 1, N),
    N == C.

test(dos_errores_descartan, [true(N == [1-gato, 1-perro])]) :-
    elementos(T),
    inicializar_candidatos(T, C),
    aplicar_respuesta(C, ladra, si, 1, C1),
    aplicar_respuesta(C1, maulla, si, 1, N).

test(mejores_candidatos, [true(M == [0-b, 0-c])]) :-
    mejores_candidatos([1-a, 0-b, 0-c], M).

test(elementos_de, [true(E == [perro, gato])]) :-
    elementos_de([0-perro, 1-gato], E).

:- end_tests(filtrado).


:- begin_tests(aprendizaje, [setup(fixture)]).

test(elemento_distinguible, [nondet]) :-
    es_distinguible(perro).

test(elemento_identico_no_es_distinguible,
     [ setup((assertz(user:es_un(clon, mamifero)),
              assertz(user:tiene(clon, ladra)))),
       cleanup((retractall(user:es_un(clon, _)),
                retractall(user:tiene(clon, _)))),
       fail
     ]) :-
    es_distinguible(perro).

:- end_tests(aprendizaje).


:- begin_tests(persistencia).

test(ida_y_vuelta,
     [ setup(tmp_file(akinator, Archivo)),
       cleanup(catch(delete_file(Archivo), _, true)),
       true(T == [es_un(a, b), tiene(a, 'con espacio')])
     ]) :-
    anexar_termino(Archivo, es_un(a, b)),
    anexar_termino(Archivo, tiene(a, 'con espacio')),
    leer_terminos(Archivo, T).

test(archivo_inexistente_da_lista_vacia, [true(T == [])]) :-
    leer_terminos('/ruta/que/no/existe.pl', T).

:- end_tests(persistencia).


:- begin_tests(interaccion).

test(texto_pregunta_de_grupo,
     [true(T == "¿Es del grupo «mamifero»?"), nondet]) :-
    texto_pregunta(es(mamifero), T).

test(texto_pregunta_de_propiedad,
     [true(T == "¿Se cumple que «tiene plumas»?"), nondet]) :-
    texto_pregunta(tiene_plumas, T).

:- end_tests(interaccion).


:- begin_tests(categorias).

test(categoria_inexistente_falla, [fail]) :-
    cargar_categoria(inventada).

test(todas_las_categorias_cargan_elementos) :-
    forall(member(Id, [animales, frutas, paises, peliculas]),
           (   cargar_categoria(Id),
               elementos(L),
               L \== []
           )).

test(la_raiz_coincide_con_la_categoria) :-
    forall(member(Id-Raiz, [animales-animal, frutas-fruta,
                            paises-pais, peliculas-pelicula]),
           (   cargar_categoria(Id),
               raiz(Raiz),
               categoria_activa(Id)
           )).

test(todo_elemento_es_distinguible_en_cada_categoria) :-
    forall(member(Id, [animales, frutas, paises, peliculas]),
           (   cargar_categoria(Id),
               forall(es_elemento(E), es_distinguible(E))
           )).

:- end_tests(categorias).
