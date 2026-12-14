# Semana 6 · Ejercicio 1: colecciones concurrentes y productor/consumidor (obligatorio)

**Rama:** `<alumno>/semana6-ej1` → PR hacia `<alumno>/integration`

## Objetivo

Implementar el patrón productor/consumidor con `BlockingCollection<T>` y practicar `ConcurrentDictionary` con mucha concurrencia.

## Tareas

1. 10 productores que generan 100 elementos cada uno.
2. 5 consumidores que leen con `GetConsumingEnumerable()` y procesan.
3. Comprueba que el total producido es igual al total consumido.
4. Una alternativa con `ConcurrentQueue<T>` y `SemaphoreSlim`.
5. Conteos por clave con `ConcurrentDictionary<string, int>` y `AddOrUpdate` con mucha concurrencia.

## Tests recomendados

- Varios productores y varios consumidores: el contador total cuadra.
- `ConcurrentDictionary`: 1000 tareas incrementan la misma clave y el valor final es el esperado.

## Entregables

- Código en `curso/Semana6/Ejercicio1/src/` y tests en `curso/Semana6/Ejercicio1/tests/`, en `net10.0`.
- `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».

## Recursos

- [`docs/Channel-vs-BlockingCollection.md`](../../../docs/Channel-vs-BlockingCollection.md)
