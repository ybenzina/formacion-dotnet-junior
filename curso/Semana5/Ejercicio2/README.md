# Semana 5 · Ejercicio 2: paralelismo con Parallel.For, Parallel.ForEach y PLINQ (obligatorio)

**Rama:** `<alumno>/semana5-ej2` → PR hacia `<alumno>/integration`

## Objetivo

Paralelizar operaciones de CPU sobre colecciones grandes y aprender patrones para evitar la contención.

## Tareas

1. Genera los datos: `var items = Enumerable.Range(0, N).ToArray();`, con N configurable.
2. Implementa:
   - `ProcessSequential(items)`: bucle `foreach`.
   - `ProcessParallelForEach(items)`: `Parallel.ForEach` con `localInit`/`localFinally`.
   - `ProcessParallelFor(items)`: `Parallel.For` con un patrón similar.
   - `ProcessPLINQ(items)`: `items.AsParallel().Select(Process).Sum()`.
3. Mide los tiempos con `Stopwatch` para N = 10 000, 100 000 y 1 000 000, y comenta cuándo mejora el paralelismo.
4. *Bonus:* un ejemplo con `Parallel.ForEachAsync` y una nota de cuándo usarlo (delegado `async`, trabajo de E/S).

## Fragmento esencial

```csharp
long total = 0;
Parallel.ForEach(items,
  () => 0L,
  (item, loopState, local) => local + Process(item),
  local => Interlocked.Add(ref total, local)
);
```

## Tests sugeridos

- Todas las versiones dan el mismo resultado.
- Si haces una versión ingenua (sin `Interlocked` ni `localInit`), muestra la contención o el error que provoca sin que el test sea inestable.

## Entregables

- Código en `curso/Semana5/Ejercicio2/src/` y tests en `curso/Semana5/Ejercicio2/tests/`, en `net10.0`.
- `curso/Semana5/Ejercicio2/ENTREGA.md` con las tablas de tiempos y tus conclusiones.
- `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».

## Recursos

- [`curso/Semana5/examples/ParallelExample`](../examples/ParallelExample/README.md)
