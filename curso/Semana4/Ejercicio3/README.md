# Semana 4 · Ejercicio 3: tests async y cancelación (obligatorio)

**Rama:** `<alumno>/semana4-ej3` → PR hacia `<alumno>/integration`

## Objetivo

Aprender a probar la cancelación y las excepciones de las tareas asíncronas.

## Tareas

1. Métodos que reciben un `CancellationToken` y cancelan las operaciones largas de forma cooperativa.
2. Tests que:
   - comprueben que, al cancelar, se lanza `OperationCanceledException` (o su derivada `TaskCanceledException`), o que la operación termina correctamente si no se cancela;
   - comprueben que las tareas liberan sus recursos al cancelarse (por ejemplo, con `try/finally`).

## Entregables

- Código en `curso/Semana4/Ejercicio3/src/` y tests en `curso/Semana4/Ejercicio3/tests/`, en `net10.0`.
- `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».

## Recursos

- [`docs/Testing-Async-Concurrency.md`](../../../docs/Testing-Async-Concurrency.md)
- [`docs/Semana5-Snippets.md`](../../../docs/Semana5-Snippets.md)
