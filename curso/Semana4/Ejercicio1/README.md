# Semana 4 · Ejercicio 1: métodos async y Task (obligatorio)

**Rama:** `<alumno>/semana4-ej1` → PR hacia `<alumno>/integration`

## Objetivo

Practicar `async`/`await` y `Task` implementando un `WebSimulator` que simula descargas y procesa su contenido.

## Tareas

1. `Task<string> DescargarPaginaAsync(string url)`: simula la E/S con `Task.Delay` y devuelve un texto.
2. `Task<int> ContarPalabrasAsync(string contenido)`: cuenta las palabras de forma asíncrona.
3. `Task<int> ContarPalabrasMultiplesAsync(IEnumerable<string> urls)`: descarga en paralelo y suma las palabras con `Task.WhenAll`.
4. Tests xUnit asíncronos (`async Task`) que validen los tres métodos, con `[Theory]`/`[InlineData]` para varios casos.

## Entregables

- Código en `curso/Semana4/Ejercicio1/src/` y tests en `curso/Semana4/Ejercicio1/tests/`, en `net10.0`.
- `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».

## Recursos

- [Implementación de tareas asincrónicas](https://learn.microsoft.com/es-es/training/modules/implement-asynchronous-tasks/)
- [`docs/Testing-Async-Concurrency.md`](../../../docs/Testing-Async-Concurrency.md)
