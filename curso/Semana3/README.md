# Semana 3: POO en C# y tests intermedios con xUnit

Antes de empezar, lee [cómo se trabaja en el curso](../README.md): entorno, ramas, PR y CI.

## Objetivos

1. Consolidar la programación orientada a objetos en C#: clases, propiedades, encapsulación, excepciones y métodos.
2. Escribir tests intermedios con xUnit: `[Fact]`, `[Theory]` e `[InlineData]`.
3. Aplicar el estilo del `.editorconfig` y revisar los avisos del editor.

## Preparación (sin entregable)

Itinerarios de Microsoft Learn:

- Recomendados: [Adición de lógica a aplicaciones de consola (Introducción a C#, parte 3)](https://learn.microsoft.com/es-es/training/paths/get-started-c-sharp-part-3/) y [Trabajo con datos de variables (parte 4)](https://learn.microsoft.com/es-es/training/paths/get-started-c-sharp-part-4/).
- Opcionales: [Creación de métodos (parte 5)](https://learn.microsoft.com/es-es/training/paths/get-started-c-sharp-part-5/) y [Depuración de aplicaciones de consola (parte 6)](https://learn.microsoft.com/es-es/training/paths/get-started-c-sharp-part-6/).

## Ejercicios

| Ejercicio | Carácter | Qué se hace |
| --- | --- | --- |
| [1. Calculadora POO](Ejercicio1/README.md) | Obligatorio | `Calculadora` con operaciones básicas y avanzadas, y tests con `Theory` |
| [2. Gestor de tareas](Ejercicio2/README.md) | Obligatorio | `Tarea` y `GestorTareas` con `List<T>` y LINQ |
| [3. Banco simple](Ejercicio3/README.md) | Opcional | Cuentas, herencia, transferencias y excepciones |
| [4. Adivina el número](Ejercicio4/README.md) | Opcional | Juego con la lógica separada de la consola para poder probarla |

En todos: código en `curso/Semana3/EjercicioM/src/` y tests en `curso/Semana3/EjercicioM/tests/`, proyectos `net10.0`. Antes de abrir el PR, `dotnet build` y `dotnet test` en local, y pega el resumen de `dotnet test` en «Cómo se ha comprobado».

## Autoevaluación

- ¿Puedes explicar qué es la encapsulación y por qué importa?
- ¿Sabes cuándo usar `[Theory]` con `[InlineData]` en lugar de varios `[Fact]`?
- ¿Has revisado los avisos del editor (panel **Problemas** de VS Code o **Lista de errores** de Visual Studio)?

## Recursos

- [`docs/Semana3-Referencia.md`](../../docs/Semana3-Referencia.md)
- [`docs/Guia-xUnit-Intermedio.md`](../../docs/Guia-xUnit-Intermedio.md)
- [`docs/Guia-EditorConfig.md`](../../docs/Guia-EditorConfig.md)
