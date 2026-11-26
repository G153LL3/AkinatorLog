:- dynamic es_un/2.
:- dynamic tiene/2.

es_un(perro,      mamifero).
es_un(gato,       mamifero).
es_un(vaca,       mamifero).
es_un(delfin,     mamifero).
es_un(murcielago, mamifero).

es_un(aguila,   ave).
es_un(loro,     ave).
es_un(pinguino, ave).
es_un(gallina,  ave).

es_un(tiburon, pez).
es_un(salmon,  pez).

es_un(serpiente,  reptil).
es_un(cocodrilo,  reptil).
es_un(tortuga,    reptil).

es_un(rana, anfibio).

es_un(abeja,     insecto).
es_un(mariposa,  insecto).

es_un(mamifero, vertebrado).
es_un(ave,      vertebrado).
es_un(pez,      vertebrado).
es_un(reptil,   vertebrado).
es_un(anfibio,  vertebrado).

es_un(insecto,      invertebrado).

es_un(vertebrado,   animal).
es_un(invertebrado, animal).


tiene(vertebrado, tiene_columna).

tiene(mamifero, amamanta).
tiene(mamifero, tiene_pelo).

tiene(ave, tiene_plumas).
tiene(ave, tiene_pico).
tiene(ave, pone_huevos).

tiene(pez, vive_en_agua).
tiene(pez, tiene_aletas).

tiene(reptil, tiene_escamas).
tiene(reptil, pone_huevos).

tiene(anfibio, pone_huevos).
tiene(anfibio, tiene_piel_humeda).

tiene(insecto, tiene_seis_patas).

tiene(perro, es_domestico).
tiene(perro, ladra).

tiene(gato, es_domestico).
tiene(gato, maulla).

tiene(vaca, es_domestico).
tiene(vaca, da_leche).

tiene(delfin, vive_en_agua).
tiene(delfin, es_inteligente).

tiene(murcielago, vuela).
tiene(murcielago, es_nocturno).

tiene(aguila, vuela).
tiene(aguila, es_depredador).

tiene(loro,   vuela).
tiene(loro,   imita_voces).

tiene(pinguino, vive_en_clima_frio).
tiene(pinguino, nada).

tiene(gallina, es_domestico).

tiene(tiburon, es_depredador).
tiene(tiburon, tiene_dientes_afilados).

tiene(salmon, es_comestible).

tiene(serpiente, no_tiene_patas).
tiene(serpiente, es_depredador).

tiene(cocodrilo, vive_en_agua).
tiene(cocodrilo, es_depredador).

tiene(tortuga, tiene_caparazon).

tiene(rana, salta).

tiene(abeja, vuela).
tiene(abeja, produce_miel).

tiene(mariposa, vuela).
tiene(mariposa, es_colorida).
