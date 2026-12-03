
es_un(naranja,   citrico).
es_un(limon,     citrico).
es_un(mandarina, citrico).
es_un(pomelo,    citrico).

es_un(mango,   tropical).
es_un(banana,  tropical).
es_un(pina,    tropical).
es_un(papaya,  tropical).
es_un(coco,    tropical).

es_un(fresa,    baya).
es_un(uva,      baya).
es_un(arandano, baya).

es_un(durazno, de_hueso).
es_un(cereza,  de_hueso).
es_un(ciruela, de_hueso).

es_un(manzana, de_pepita).
es_un(pera,    de_pepita).

es_un(sandia, cucurbitacea).
es_un(melon,  cucurbitacea).

es_un(citrico,      fruta).
es_un(tropical,     fruta).
es_un(baya,         fruta).
es_un(de_hueso,     fruta).
es_un(de_pepita,    fruta).
es_un(cucurbitacea, fruta).


tiene(citrico, es_acida).
tiene(citrico, tiene_gajos).
tiene(citrico, tiene_vitamina_c).

tiene(tropical, crece_en_clima_calido).

tiene(baya, es_pequena).

tiene(de_hueso, tiene_hueso).

tiene(de_pepita, tiene_pepitas).

tiene(cucurbitacea, es_grande).
tiene(cucurbitacea, tiene_mucha_agua).


tiene(naranja,   es_naranja).
tiene(naranja,   es_dulce).
tiene(limon,     es_amarilla).
tiene(limon,     es_muy_acida).
tiene(mandarina, es_naranja).
tiene(mandarina, se_pela_facil).
tiene(pomelo,    es_amarga).

tiene(mango,  es_amarilla).
tiene(mango,  tiene_hueso).
tiene(banana, es_amarilla).
tiene(banana, tiene_forma_curva).
tiene(pina,   tiene_corona).
tiene(pina,   es_acida).
tiene(papaya, es_naranja).
tiene(papaya, tiene_semillas_negras).
tiene(coco,   tiene_cascara_dura).
tiene(coco,   tiene_agua_dentro).

tiene(fresa,    es_roja).
tiene(fresa,    tiene_semillas_por_fuera).
tiene(uva,      es_morada).
tiene(uva,      crece_en_racimos).
tiene(arandano, es_azul).

tiene(durazno, es_naranja).
tiene(durazno, tiene_piel_aterciopelada).
tiene(cereza,  es_roja).
tiene(cereza,  tiene_rabito).
tiene(ciruela, es_morada).
tiene(ciruela, tiene_piel_lisa).

tiene(manzana, es_roja).
tiene(manzana, es_crujiente).
tiene(pera,    es_verde).
tiene(pera,    tiene_forma_de_lagrima).

tiene(sandia, es_roja).
tiene(sandia, tiene_cascara_verde).
tiene(melon,  es_amarilla).
tiene(melon,  tiene_cascara_rugosa).
