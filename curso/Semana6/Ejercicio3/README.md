# Semana 6 · Ejercicio 3: Download Manager como pipeline (obligatorio, integrador)

**Rama:** `<alumno>/semana6-ej3` → PR hacia `<alumno>/integration`

## Objetivo

Integrar asincronía, paralelismo y colecciones concurrentes en un gestor de descargas por partes.

Si hiciste el [ejercicio 4 de la semana 4](../../Semana4/Ejercicio4/README.md), cópialo a `curso/Semana6/Ejercicio3/` y refactorízalo. Si no, impleméntalo desde cero o parte del esqueleto [`DownloadManagerSkeleton`](../examples/DownloadManagerSkeleton/README.md).

## Diseño

- `DownloadManager` recibe un `DownloadRequest` con `Uri`, `Destination` y `Parts`.
- Por fichero: productor (genera `ChunkRequest`) → etapa de descarga de partes (N *workers*) → etapa de ensamblado.
- Dos versiones del pipeline: con **`BlockingCollection`** y con **`Channel<T>`** acotado (*bounded*).
- Cancelación (`CancellationToken`), reintentos por parte fallida y progreso con `IProgress<T>`.

## Tareas

1. Una versión simulada (`Task.Delay`) para no depender de E/S real.
2. Pipeline con `BlockingCollection`: `CompleteAdding()` y *workers* que consumen con `GetConsumingEnumerable()`.
3. Pipeline con `Channel.CreateBounded` y `ReadAllAsync`.
4. Tests que simulan fallos en partes y validan los reintentos y que la descarga se completa.
5. Documenta los parámetros `MaxConcurrentDownloads`, `MaxConcurrentPartsPerFile` y `MaxRetriesPerPart`.

## Entregables

- Código en `curso/Semana6/Ejercicio3/src/` y tests en `curso/Semana6/Ejercicio3/tests/`, en `net10.0`.
- `curso/Semana6/Ejercicio3/ENTREGA.md` con un diagrama ASCII breve, los parámetros y ejemplos de ejecución en modo simulado.
- `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».

## Recursos

- [`docs/Channel-vs-BlockingCollection.md`](../../../docs/Channel-vs-BlockingCollection.md)
- [`curso/Semana6/examples/ChannelPipeline`](../examples/ChannelPipeline/README.md)
