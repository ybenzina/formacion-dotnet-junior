# Semana 2: Git avanzado, solución multiproyecto y primeros tests

Antes de empezar, lee [cómo se trabaja en el curso](../README.md): entorno, ramas, PR y CI.

## Objetivos

1. Reescribir el historial de tu rama con `git rebase -i` antes de pedir revisión.
2. Crear una solución .NET con varios proyectos: una biblioteca (`Core`) y una consola que la usa.
3. Escribir y ejecutar tus primeros tests con xUnit.

## Preparación (sin entregable)

Como complemento, el itinerario [Creación y ejecución de aplicaciones de consola de C# sencillas (Introducción a C#, parte 2)](https://learn.microsoft.com/es-es/training/paths/get-started-c-sharp-part-2/) de Microsoft Learn.

## Ejercicios

| Ejercicio | Qué se hace | Entregable |
| --- | --- | --- |
| [1. Git avanzado](Ejercicio1/README.md) | Varios commits pequeños que combinas con `git rebase -i` | PR con un historial limpio |
| [2. Solución multiproyecto](Ejercicio2/README.md) | Solución `MyApp` con `MyApp.Core` y `MyApp.Console` | Solución en `curso/Semana2/MyApp/` |
| [3. Test básico con xUnit](Ejercicio3/README.md) | Proyecto `MyApp.Core.Tests` para `ServicioSaludo` | Tests en `curso/Semana2/MyApp/tests/` |

Los ejercicios 2 y 3 trabajan sobre la **misma solución**, `curso/Semana2/MyApp/`: el 3 añade los tests a lo que hiciste en el 2. Haz el ejercicio 3 cuando el PR del 2 esté fusionado en tu `<alumno>/integration`.

## Ampliaciones opcionales

Si te sobra tiempo, abre un issue con la plantilla «Mejora ServicioSaludo» y resuélvelo en su propia rama (`<alumno>/semana2-mejora`) y PR:

- `Saludar` admite `null`, cadenas vacías y espacios sobrantes. Decide qué debe devolver en cada caso y explícalo en el PR.
- Tests para esos casos límite.
- Un `README.md` en cada proyecto de `curso/Semana2/MyApp/src/` con cómo compilar, ejecutar y probar.

## Autoevaluación

- ¿Puedes explicar qué hace `git rebase -i` y por qué se usa antes de pedir revisión?
- ¿Entiendes cómo se relacionan una solución, sus proyectos y las referencias entre ellos?
- ¿Sabes ejecutar un test con xUnit y leer su resultado?

## Recursos

- [Git: reescribiendo la historia](https://git-scm.com/book/es/v2/Herramientas-de-Git-Reescribiendo-la-Historia) y [reorganizar el trabajo realizado (rebase)](https://git-scm.com/book/es/v2/Ramificaciones-en-Git-Reorganizar-el-Trabajo-Realizado)
- [Creación de una biblioteca de clases .NET](https://learn.microsoft.com/es-es/dotnet/core/tutorials/library-with-visual-studio-code)
- [Prueba unitaria de código C# con dotnet test y xUnit](https://learn.microsoft.com/es-es/dotnet/core/testing/unit-testing-csharp-with-xunit)
- [`docs/Semana2-Referencia.md`](../../docs/Semana2-Referencia.md)
