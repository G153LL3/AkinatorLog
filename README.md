# AkinatorLog

Juego de adivinar elementos (animales, personajes, países...) con preguntas de sí/no, hecho en **Prolog** para la asignatura Programación Declarativa.

## Cómo ejecutarlo

```bash
swipl main.pl
# y dentro de Prolog:
# ?- menu.
```

## Estructura

- `main.pl`: punto de entrada.
- `src/`: reglas y lógica del programa.
- `data/`: bases de conocimiento (hechos) por categoría.

## Estado

- [x] Etapa 1: base de conocimiento y herencia de propiedades
- [x] Etapa 2: ciclo de preguntas y filtrado de candidatos
- [x] Etapa 3: selección inteligente de preguntas
- [x] Etapa 4: aprendizaje y persistencia
- [x] Etapa 5: tolerancia a errores
- [x] Etapa 6: estadísticas, explicación del razonamiento y modo inverso
- [x] Etapa 7: múltiples categorías (animales, frutas, países, películas)