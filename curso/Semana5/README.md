# Semana 5: tasks, threads y sincronización

Antes de empezar, lee [cómo se trabaja en el curso](../README.md): entorno, ramas, PR y CI.

## Objetivos

1. Reforzar `async`/`await` y `Task`.
2. Entender `Thread` frente a `Task`, incluidos el `ThreadPool` y los hilos en segundo plano.
3. Paralelizar trabajo de CPU con `Parallel.For`, `Parallel.ForEach` y PLINQ.
4. Conocer las primitivas de sincronización `lock`, `Monitor`, `Mutex` e `Interlocked`.
5. Repasar las colecciones básicas: `List`, `Dictionary`, `Stack` y `Queue`.

## Ejercicios

Los cuatro son obligatorios.

| Ejercicio | Qué se hace | Además del código y los tests |
| --- | --- | --- |
| [1. Thread frente a Task](Ejercicio1/README.md) | El mismo trabajo con cuatro enfoques y cancelación en la versión `Task` | `ENTREGA.md` con tiempos y observaciones |
| [2. Paralelismo de CPU](Ejercicio2/README.md) | Secuencial, `Parallel.ForEach`, `Parallel.For` y PLINQ | `ENTREGA.md` con tablas de tiempos y conclusiones |
| [3. Sincronización](Ejercicio3/README.md) | Añadir `Monitor` y `Mutex` al contador de la semana 4 | `ENTREGA.md` con las diferencias entre primitivas |
| [4. Colecciones básicas](Ejercicio4/README.md) | `List`, `Dictionary`, `Stack` y `Queue` con casos límite | `ENTREGA.md` con ejemplos y recomendaciones |

En todos: código en `curso/Semana5/EjercicioM/src/` y tests en `curso/Semana5/EjercicioM/tests/`, proyectos `net10.0`. La excepción es el ejercicio 3, que amplía el proyecto de la semana 4 en lugar de copiarlo. Las explicaciones van en `curso/Semana5/EjercicioM/ENTREGA.md`, no en el `README.md` del enunciado.

Comprobaciones antes de abrir cada PR:

- `dotnet build` y `dotnet test` pasan en local; pega el resumen de `dotnet test` en «Cómo se ha comprobado».
- Los tests de concurrencia son estables: deben pasar en todas las ejecuciones, también en la CI.
- Nada de `.Result` ni `.Wait()` en código asíncrono.
- Avisos del editor y del `.editorconfig` revisados.

## Autoevaluación

- ¿Sabes cuándo usar un `Thread`, el `ThreadPool` o una `Task`?
- ¿Sabes cuándo el paralelismo mejora el rendimiento y cuándo lo empeora?
- ¿Sabes en qué se diferencian `lock`, `Monitor`, `Mutex` e `Interlocked`?

## Recursos

- [`curso/Semana5/examples/ParallelExample`](examples/ParallelExample/README.md): ejemplo de `Parallel.ForEach` con `localInit` e `Interlocked`
- [`docs/Semana5-Snippets.md`](../../docs/Semana5-Snippets.md)
- [`docs/LINQ-QuickRef.md`](../../docs/LINQ-QuickRef.md)
- [`docs/Testing-Async-Concurrency.md`](../../docs/Testing-Async-Concurrency.md)
