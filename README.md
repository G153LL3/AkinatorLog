# AkinatorLog

Juego de adivinar elementos (animales, personajes, países...) con preguntas de sí/no, hecho en **Prolog** para la asignatura Programación Declarativa.

Piensa en un animal, una fruta, un país o una película y el programa lo adivina. Si falla, **aprende** y lo recuerda. También puedes jugar al revés: el programa piensa y tú adivinas.

## Funcionalidades

- **Selección inteligente de preguntas:** elige la que mejor divide a los candidatos restantes (idea de búsqueda binaria).
- **Herencia de características:** `perro` es `mamifero`, y `mamifero` es `vertebrado`. Si dices «es mamífero», no pregunta si es vertebrado.
- **Respuesta «no sé»:** sigue sin descartar candidatos.
- **Tolerancia a errores:** un elemento no se descarta al primer «no» contradictorio; acumula puntos de penalización (configurable).
- **Aprendizaje y persistencia:** incorpora elementos nuevos y los guarda en archivos para futuras partidas.
- **Explicación del razonamiento:** muestra por qué concluyó lo que concluyó (y de dónde viene cada propiedad).
- **Modo inverso:** el sistema piensa un elemento y responde tus preguntas consultando su base de conocimiento.
- **Estadísticas:** partidas ganadas/perdidas y preguntas usadas, por categoría y modo.
- **Cuatro categorías:** animales, frutas, países y películas (se pueden añadir más).

## Requisitos

- [SWI-Prolog](https://www.swi-prolog.org/) 9 o superior.

## Cómo ejecutarlo


Desde la **raíz del proyecto**:

```bash
swipl main.pl
```

Y dentro de Prolog:

```prolog
?- menu.
```

## Estructura del proyecto

```
akinator-log/
├── main.pl                  Punto de entrada: carga los módulos
├── data/
│   ├── animales.pl          Conocimiento base por categoría (solo hechos)
│   ├── frutas.pl
│   ├── paises.pl
│   ├── peliculas.pl
│   └── aprendido_*.pl       Generados jugando (ignorados por git)
├── src/
│   ├── herencia.pl          Reglas de inferencia (herencia de propiedades)
│   ├── filtrado.pl          Candidatos, penalizaciones y elección de preguntas
│   ├── interaccion.pl       Entrada/salida por consola
│   ├── juego.pl             Modo en que el sistema adivina
│   ├── inverso.pl           Modo en que el usuario adivina
│   ├── aprendizaje.pl       Incorporar elementos nuevos
│   ├── explicacion.pl       Explicar el razonamiento
│   ├── estadisticas.pl      Registro de partidas
│   ├── categorias.pl        Gestión y carga de categorías
│   ├── persistencia.pl      Guardar/leer términos en archivos
│   └── menu.pl              Menú principal
└── tests/
    └── tests.pl             Pruebas automáticas (plunit)
```

## Cómo funciona 

El conocimiento son **hechos**:

```prolog
es_un(perro, mamifero).       % jerarquía
es_un(mamifero, vertebrado).
tiene(mamifero, amamanta).    % característica (se hereda)
tiene(perro, ladra).          % característica propia
```

Una **regla recursiva** deduce los ancestros y otra deduce las propiedades heredadas. En cada turno:

1. Se elige la pregunta que reparte los candidatos en dos mitades lo más parecidas posible.
2. Según la respuesta, se actualiza la **penalización** de cada candidato y se descarta a los que superan la tolerancia.
3. Se repite hasta que queda uno o no hay más preguntas útiles.


## Configuración

- **Tolerancia a errores:** hecho `tolerancia/1` en `src/juego.pl` (0 = estricto, 1 = tolera una respuesta equivocada).
- **Intentos en el modo inverso:** hecho `max_fallos/1` en `src/inverso.pl`.


## Autor

Yisell Velázquez Ochoa · Programación Declarativa · 
