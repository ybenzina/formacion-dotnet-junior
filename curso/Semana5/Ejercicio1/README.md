# Semana 5 · Ejercicio 1: Thread frente a Task (obligatorio)

**Rama:** `<alumno>/semana5-ej1` → PR hacia `<alumno>/integration`

## Objetivo

Implementar el mismo trabajo de CPU con cuatro enfoques y comparar su ergonomía, su cancelación y su rendimiento.

## Tareas

1. Implementa `long DoWork(int i)` (ver el fragmento).
2. Implementa los cuatro *runners*:
   - `RunnerThreads(int n)`: crea N `Thread`, los arranca con `Start()` y espera con `Join()`.
   - `RunnerBackgroundThreads(int n)`: igual, pero con `IsBackground = true`.
   - `RunnerThreadPool(int n)`: usa `ThreadPool.QueueUserWorkItem` y coordina con `CountdownEvent`.
   - `RunnerTasks(int n, CancellationToken ct)`: usa `Task.Run` y `Task.WhenAll`, con cancelación.
3. Mide los tiempos con `Stopwatch` y anota tus observaciones en `ENTREGA.md`.

## Fragmentos

```csharp
long DoWork(int i)
{
    long acc = 0;
    for (int k = 0; k < 100_000; k++)
        acc += (i * 31 + k) % 97;
    return acc;
}
```

```csharp
// Runner con Task
public async Task<long> RunnerTasks(int n, CancellationToken ct)
{
    var tasks = Enumerable.Range(0, n).Select(i => Task.Run(() => DoWork(i), ct));
    var results = await Task.WhenAll(tasks);
    return results.Sum();
}
```

## Tests sugeridos

- `TasksAndThreads_ShouldReturnSameTotal`: todos los *runners* dan el mismo total.
- `RunnerTasks_Cancels`: comportamiento al cancelar con `CancellationTokenSource`.

## Entregables

- Código en `curso/Semana5/Ejercicio1/src/` y tests xUnit en `curso/Semana5/Ejercicio1/tests/`, en `net10.0`.
- `curso/Semana5/Ejercicio1/ENTREGA.md` con los tiempos medidos y tus observaciones.
- `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».
