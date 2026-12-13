# Semana 5 · Ejercicio 3: sincronización con lock, Monitor, Mutex e Interlocked (obligatorio)

**Rama:** `<alumno>/semana5-ej3` → PR hacia `<alumno>/integration`

## Objetivo

Añadir `Monitor` y `Mutex` a las versiones del contador y entender en qué se diferencian en alcance y coste.

## Tareas

1. Amplía el contador del [ejercicio 2 de la semana 4](../../Semana4/Ejercicio2/README.md) en su propio proyecto, `curso/Semana4/Ejercicio2/`. No lo copies: el código duplicado empeora el análisis de SonarQube, y la versión ya revisada queda en el historial de Git. Añade:
   - `IncrementarConMonitor()`: `Monitor.Enter`/`Monitor.Exit` con `try/finally`.
   - `IncrementarConMutex()`: `Mutex.WaitOne()`/`ReleaseMutex()`.
2. Tests: amplía los de la semana 4 con los de `Monitor` y `Mutex`.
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

- Los cambios en el código y los tests de `curso/Semana4/Ejercicio2/`.
- `curso/Semana5/Ejercicio3/ENTREGA.md` con tus conclusiones.
- `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».
