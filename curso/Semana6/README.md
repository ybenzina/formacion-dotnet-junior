# Semana 6: colecciones concurrentes, LINQ y pipelines

Antes de empezar, lee [cómo se trabaja en el curso](../README.md): entorno, ramas, PR y CI.

## Objetivos

1. Dominar las colecciones concurrentes y el patrón productor/consumidor (`BlockingCollection`, `ConcurrentDictionary`).
2. Aprender LINQ y delegados, como preparación para las consultas con Entity Framework.
3. Implementar o refactorizar un gestor de descargas como pipeline (`BlockingCollection` y `Channel<T>`): el ejercicio integrador del curso.

## Ejercicios

Los tres son obligatorios.

| Ejercicio | Qué se hace | Además del código y los tests |
| --- | --- | --- |
| [1. Colecciones concurrentes](Ejercicio1/README.md) | Productor/consumidor con `BlockingCollection` y conteos con `ConcurrentDictionary` | — |
| [2. LINQ y delegados](Ejercicio2/README.md) | Consultas LINQ y un `Filtrar<T>` propio con `Func` | `ENTREGA.md` con ejemplos y notas sobre la ejecución diferida |
| [3. Download Manager](Ejercicio3/README.md) | Gestor de descargas por partes como pipeline | `ENTREGA.md` con un diagrama breve y cómo ejecutarlo |

En todos: código en `curso/Semana6/EjercicioM/src/` y tests en `curso/Semana6/EjercicioM/tests/`, proyectos `net10.0`. Nunca copies código de otro ejercicio: amplíalo en su sitio (ver el ejercicio 3). Las explicaciones van en `curso/Semana6/EjercicioM/ENTREGA.md`, no en el `README.md` del enunciado.

Comprobaciones antes de abrir cada PR:

- `dotnet build` y `dotnet test` pasan en local; pega el resumen de `dotnet test` en «Cómo se ha comprobado».
- Tests robustos: con carga suficiente y estables en todas las ejecuciones, también en la CI.
- Avisos del editor y del `.editorconfig` revisados.

## Autoevaluación

- ¿Sabes cuándo usar `BlockingCollection` y cuándo `Channel<T>`?
- ¿Sabes qué es la ejecución diferida de LINQ y cuándo se materializa una consulta?
- ¿Sabes explicar las etapas de tu pipeline y cómo se propagan la cancelación y los errores?

## Recursos

- Ejemplos: [`ChannelPipeline`](examples/ChannelPipeline/README.md) y [`DownloadManagerSkeleton`](examples/DownloadManagerSkeleton/README.md)
- [`docs/Channel-vs-BlockingCollection.md`](../../docs/Channel-vs-BlockingCollection.md)
- [`docs/LINQ-QuickRef.md`](../../docs/LINQ-QuickRef.md)
- [`docs/Delegados-Lambdas-Expressions.md`](../../docs/Delegados-Lambdas-Expressions.md)
- [`docs/Testing-Async-Concurrency.md`](../../docs/Testing-Async-Concurrency.md)
