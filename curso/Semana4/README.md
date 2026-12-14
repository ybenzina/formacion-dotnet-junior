# Semana 4: asincronía y multihilo

Antes de empezar, lee [cómo se trabaja en el curso](../README.md): entorno, ramas, PR y CI.

## Objetivos

1. Usar `async`/`await` y `Task` con soltura.
2. Entender la sincronización básica: `lock`, `SemaphoreSlim` e `Interlocked`.
3. Probar métodos asíncronos y la cancelación con xUnit.

## Preparación

Recurso obligatorio: [Implementación de tareas asincrónicas](https://learn.microsoft.com/es-es/training/modules/implement-asynchronous-tasks/) (Microsoft Learn).

## Ejercicios

| Ejercicio | Carácter | Qué se hace |
| --- | --- | --- |
| [1. Métodos async y Task](Ejercicio1/README.md) | Obligatorio | `WebSimulator` con descargas simuladas y `Task.WhenAll` |
| [2. Concurrencia y sincronización](Ejercicio2/README.md) | Obligatorio | `ContadorConcurrente` y `AccesoLimitado` con `SemaphoreSlim` |
| [3. Tests async y cancelación](Ejercicio3/README.md) | Obligatorio | Métodos con `CancellationToken` y sus tests |
| [4. Descargador paralelo tolerante a fallos](Ejercicio4/README.md) | Opcional, avanzado | Descargas por partes con reintentos, límite de concurrencia y progreso |

En todos: código en `curso/Semana4/EjercicioM/src/` y tests en `curso/Semana4/EjercicioM/tests/`, proyectos `net10.0`.

Comprobaciones antes de abrir cada PR:

- `dotnet build` y `dotnet test` pasan en local; pega el resumen de `dotnet test` en «Cómo se ha comprobado».
- Los tests asíncronos son `async Task`.
- Nada de `.Result` ni `.Wait()` en código asíncrono.
- Avisos del editor y del `.editorconfig` revisados.

## Autoevaluación

- ¿Sabes explicar qué pasa en un `await` y por qué no bloquea el hilo?
- ¿Sabes qué es una *race condition* y cómo la evitan `lock` e `Interlocked`?
- ¿Sabes cancelar una operación larga de forma cooperativa?

## Recursos

- [`docs/Asincronía y Concurrencia.md`](<../../docs/Asincronía y Concurrencia.md>)
- [`docs/Semana5-Snippets.md`](../../docs/Semana5-Snippets.md): fragmentos de `async`, `lock`, `SemaphoreSlim`, `Interlocked` y `CancellationToken`
- [`docs/Testing-Async-Concurrency.md`](../../docs/Testing-Async-Concurrency.md)
