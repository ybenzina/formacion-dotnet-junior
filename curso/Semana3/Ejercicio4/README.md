# Semana 3 · Ejercicio 4: adivina el número (opcional)

**Rama:** `<alumno>/semana3-ej4` → PR hacia `<alumno>/integration`

## Objetivo

Implementar el juego «adivina el número» con las clases `Juego`, `GeneradorNumeros` y `RegistroPartida`, y practicar el diseño orientado a objetos.

## Tareas

1. `Juego` encapsula la lógica de rondas e intentos.
2. La lógica no depende de `Console.ReadLine`: `Juego` tiene una API que se puede usar desde los tests.
3. Tests que simulan jugadas y validan las respuestas (mayor, menor, fin de juego).
4. Opcional: una consola que use `Juego` para jugar.

## Entregables

- Código en `curso/Semana3/Ejercicio4/src/` (biblioteca `Juego` y, si la haces, la consola).
- Tests en `curso/Semana3/Ejercicio4/tests/Juego.Tests/`.
- Proyectos en `net10.0`; `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».

## Recursos

- [`docs/Semana3-Referencia.md`](../../../docs/Semana3-Referencia.md)
