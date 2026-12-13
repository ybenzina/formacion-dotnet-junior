# Semana 3 · Ejercicio 1: calculadora POO con tests (obligatorio)

**Rama:** `<alumno>/semana3-ej1` → PR hacia `<alumno>/integration`

## Objetivo

Implementar una clase `Calculadora` orientada a objetos con operaciones básicas y avanzadas, respetando la encapsulación, y probarla con tests intermedios de xUnit.

## Tareas

1. Métodos `Sumar`, `Restar`, `Multiplicar` y `Dividir`. `Dividir` lanza una excepción si el divisor es 0.
2. Al menos dos operaciones más, por ejemplo `Potencia`, `RaizCuadrada` o `Modulo`.
3. Opcional: un contador interno de operaciones expuesto como propiedad de solo lectura.
4. Tests:
   - `[Fact]` para los casos especiales (división por cero → excepción).
   - `[Theory]` con `[InlineData]` para varios casos de `Sumar` y `Multiplicar`.

## Entregables

- Biblioteca `CalculadoraLib` en `curso/Semana3/Ejercicio1/src/CalculadoraLib/`.
- Tests en `curso/Semana3/Ejercicio1/tests/CalculadoraLib.Tests/`.
- Proyectos en `net10.0`; `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».
- Sin avisos relevantes del editor ni del `.editorconfig` sin revisar, y sin `bin/` ni `obj/` en el PR.

## Recursos

- [`docs/Guia-xUnit-Intermedio.md`](../../../docs/Guia-xUnit-Intermedio.md)
- [`docs/Semana3-Referencia.md`](../../../docs/Semana3-Referencia.md)
