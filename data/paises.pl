
es_un(argentina, america_del_sur).
es_un(brasil,    america_del_sur).
es_un(peru,      america_del_sur).
es_un(chile,     america_del_sur).
es_un(colombia,  america_del_sur).

es_un(mexico, america_del_norte).
es_un(cuba,   america_del_norte).
es_un(canada, america_del_norte).

es_un(espana,   europa).
es_un(francia,  europa).
es_un(italia,   europa).
es_un(alemania, europa).

es_un(japon, asia).
es_un(china, asia).
es_un(india, asia).

es_un(egipto, africa).
es_un(kenia,  africa).

es_un(australia, oceania).


es_un(america_del_sur,   america).
es_un(america_del_norte, america).

es_un(america, pais).
es_un(europa,  pais).
es_un(asia,    pais).
es_un(africa,  pais).
es_un(oceania, pais).


tiene(america_del_norte, esta_en_el_hemisferio_norte).
tiene(europa,            esta_en_el_hemisferio_norte).


tiene(argentina, habla_espanol).
tiene(argentina, es_famoso_por_el_tango).
tiene(brasil,    habla_portugues).
tiene(brasil,    tiene_selva_amazonica).
tiene(peru,      habla_espanol).
tiene(peru,      tiene_machu_picchu).
tiene(chile,     habla_espanol).
tiene(chile,     tiene_forma_alargada).
tiene(colombia,  habla_espanol).
tiene(colombia,  produce_cafe).

tiene(mexico, habla_espanol).
tiene(mexico, tiene_piramides_mayas).
tiene(cuba,   habla_espanol).
tiene(cuba,   es_isla).
tiene(canada, habla_ingles).
tiene(canada, habla_frances).

tiene(espana,   habla_espanol).
tiene(espana,   usa_euro).
tiene(espana,   es_famoso_por_el_flamenco).
tiene(francia,  habla_frances).
tiene(francia,  usa_euro).
tiene(francia,  tiene_torre_eiffel).
tiene(italia,   habla_italiano).
tiene(italia,   usa_euro).
tiene(italia,   tiene_forma_de_bota).
tiene(alemania, habla_aleman).
tiene(alemania, usa_euro).

tiene(japon, habla_japones).
tiene(japon, es_isla).
tiene(china, habla_chino).
tiene(china, tiene_gran_muralla).
tiene(india, habla_hindi).
tiene(india, tiene_taj_mahal).

tiene(egipto, habla_arabe).
tiene(egipto, tiene_piramides).
tiene(egipto, tiene_rio_nilo).
tiene(kenia,  habla_suajili).
tiene(kenia,  tiene_safaris).

tiene(australia, habla_ingles).
tiene(australia, tiene_canguros).
