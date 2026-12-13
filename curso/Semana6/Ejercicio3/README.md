# Semana 6 · Ejercicio 3: Download Manager como pipeline (obligatorio, integrador)

**Rama:** `<alumno>/semana6-ej3` → PR hacia `<alumno>/integration`

## Objetivo

Integrar asincronía, paralelismo y colecciones concurrentes en un gestor de descargas por partes.

Si hiciste el [ejercicio 4 de la semana 4](../../Semana4/Ejercicio4/README.md), refactorízalo en su propio proyecto, `curso/Semana4/Ejercicio4/`. No lo copies: el código duplicado empeora el análisis de SonarQube, y la versión ya revisada queda en el historial de Git. Si no lo hiciste, impleméntalo en `curso/Semana6/Ejercicio3/` desde cero o partiendo del esqueleto [`DownloadManagerSkeleton`](../examples/DownloadManagerSkeleton/README.md).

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

- Código y tests en `curso/Semana6/Ejercicio3/` (`src/` y `tests/`, `net10.0`), o los cambios en `curso/Semana4/Ejercicio4/` si partes de tu ejercicio de la semana 4.
- `curso/Semana6/Ejercicio3/ENTREGA.md` con un diagrama ASCII breve, los parámetros y ejemplos de ejecución en modo simulado.
- `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».

## Recursos

- [`docs/Channel-vs-BlockingCollection.md`](../../../docs/Channel-vs-BlockingCollection.md)
- [`curso/Semana6/examples/ChannelPipeline`](../examples/ChannelPipeline/README.md)
