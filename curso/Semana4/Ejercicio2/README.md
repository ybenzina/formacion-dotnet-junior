# Semana 4 · Ejercicio 2: concurrencia y sincronización (obligatorio)

**Rama:** `<alumno>/semana4-ej2` → PR hacia `<alumno>/integration`

## Objetivo

Entender las *race conditions* y aplicar la sincronización con `lock`, `SemaphoreSlim` e `Interlocked`.

## Tareas

1. `ContadorConcurrente` con tres versiones:
   - sin sincronización, para ver la *race condition*;
   - con `lock`;
   - con `Interlocked.Increment`.
2. `AccesoLimitado`, que usa `SemaphoreSlim` para permitir como máximo N operaciones a la vez.
3. Tests que:
   - lancen 1000 tareas en paralelo que incrementan el contador y comprueben el resultado de las versiones sincronizadas;
   - muestren la diferencia entre la versión sin sincronizar y las sincronizadas;
   - comprueben que `AccesoLimitado` nunca supera N operaciones simultáneas.

La CI ejecuta los tests en cada push. Un test que *espera* que la versión sin sincronizar dé un resultado erróneo puede pasar o fallar según la ejecución. Piensa cómo mostrar esa diferencia sin que el test sea inestable, y explica tu solución en el PR.

## Entregables

- Código en `curso/Semana4/Ejercicio2/src/` y tests en `curso/Semana4/Ejercicio2/tests/`, en `net10.0`.
- `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».

## Recursos

- [`docs/Asincronía y Concurrencia.md`](<../../../docs/Asincronía y Concurrencia.md>)
- [`docs/Testing-Async-Concurrency.md`](../../../docs/Testing-Async-Concurrency.md)
