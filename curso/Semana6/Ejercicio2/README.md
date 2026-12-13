# Semana 6 · Ejercicio 2: LINQ y delegados (obligatorio)

**Rama:** `<alumno>/semana6-ej2` → PR hacia `<alumno>/integration`

## Objetivo

Dominar las consultas LINQ básicas y usar delegados (`Func`, `Action`) para crear API flexibles.

## Tareas

1. Crea la clase `Alumno` y una lista de ejemplo con datos ficticios.
2. Consultas con `Where`, `Select`, `OrderBy`, `GroupBy`, `Join`, `Average` y `Sum`, materializadas con `ToList()` cuando haga falta.
3. Implementa `Filtrar<T>(IEnumerable<T>, Func<T, bool>)` y compáralo con `Where`.
4. Tests: lista vacía, todos aprobados, empates y comparación de `Filtrar` con `Where`.

## Extras opcionales

- PLINQ (`AsParallel()`) y `WithDegreeOfParallelism`.
- Una demo breve de `Expression<Func<T, bool>>`.

## Entregables

- Código en `curso/Semana6/Ejercicio2/src/` y tests en `curso/Semana6/Ejercicio2/tests/`, en `net10.0`.
- `curso/Semana6/Ejercicio2/ENTREGA.md` con ejemplos y notas sobre la ejecución diferida.
- `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».

## Recursos

- [`docs/LINQ-QuickRef.md`](../../../docs/LINQ-QuickRef.md)
- [`docs/Delegados-Lambdas-Expressions.md`](../../../docs/Delegados-Lambdas-Expressions.md)
