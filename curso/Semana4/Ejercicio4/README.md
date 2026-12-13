# Semana 4 · Ejercicio 4: descargador paralelo tolerante a fallos (opcional, avanzado)

**Rama:** `<alumno>/semana4-ej4` → PR hacia `<alumno>/integration`

## Objetivo

Implementar un gestor de descargas que aproveche la asincronía y tolere fallos:

- descarga varios ficheros en paralelo (simulados o reales);
- descarga cada fichero por partes (*chunks*) y reintenta solo las partes que fallan;
- limita la concurrencia (N descargas o M partes simultáneas por fichero);
- informa del progreso por fichero y global.

## Tareas propuestas

1. `DownloadManager`:
   - recibe una lista de URL (o de simuladores);
   - lanza como máximo `MaxConcurrentDownloads` descargas a la vez (con `SemaphoreSlim`);
   - usa `ChunkedDownloader` para descargar las partes de cada fichero.
2. `ChunkedDownloader`:
   - divide el fichero en N partes (simuladas por rangos de bytes);
   - descarga las partes en paralelo con el límite `MaxConcurrentPartsPerFile`;
   - si una parte falla, la reintenta hasta `MaxRetriesPerPart` veces. Solo esa parte.
3. Progreso y reintentos:
   - informa del estado con `IProgress<T>` o con un evento `ProgressChanged`;
   - registra los reintentos hechos y los fallidos.
4. Tests:
   - simula fallos en algunas partes y comprueba que solo se reintentan esas y que la descarga termina si los reintentos tienen éxito;
   - comprueba que nunca se supera `MaxConcurrentDownloads`.

Puedes usar como punto de partida el esqueleto de [`curso/Semana6/examples/DownloadManagerSkeleton`](../../Semana6/examples/DownloadManagerSkeleton/README.md). En la semana 6 retomarás este gestor como pipeline.

## Entregables

- Código en `curso/Semana4/Ejercicio4/src/`, en `net10.0`. Los tests son opcionales y van en `curso/Semana4/Ejercicio4/tests/`.
- En el PR, cómo simular fallos y reintentos.
