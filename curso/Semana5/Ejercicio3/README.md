# Semana 5 · Ejercicio 3: sincronización con lock, Monitor, Mutex e Interlocked (obligatorio)

**Rama:** `<alumno>/semana5-ej3` → PR hacia `<alumno>/integration`

## Objetivo

Añadir `Monitor` y `Mutex` a las versiones del contador y entender en qué se diferencian en alcance y coste.

## Tareas

1. Parte del contador del [ejercicio 2 de la semana 4](../../Semana4/Ejercicio2/README.md). Cópialo a `curso/Semana5/Ejercicio3/` para que el ejercicio de la semana 4 quede tal como se revisó, y añade:
   - `IncrementarConMonitor()`: `Monitor.Enter`/`Monitor.Exit` con `try/finally`.
   - `IncrementarConMutex()`: `Mutex.WaitOne()`/`ReleaseMutex()`.
2. Tests: reutiliza los de la semana 4 y añade los de `Monitor` y `Mutex`.
3. Explica en `ENTREGA.md` las diferencias entre `lock` (azúcar sintáctico sobre `Monitor`), `Monitor` y `Mutex`.

## Fragmentos

```csharp
// Monitor
Monitor.Enter(_lockObj);
try { _count++; }
finally { Monitor.Exit(_lockObj); }

// Mutex
_mutex.WaitOne();
try { _count++; }
finally { _mutex.ReleaseMutex(); }
```

## Entregables

- Código en `curso/Semana5/Ejercicio3/src/` y tests en `curso/Semana5/Ejercicio3/tests/`, en `net10.0`.
- `curso/Semana5/Ejercicio3/ENTREGA.md` con tus conclusiones.
- `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».
