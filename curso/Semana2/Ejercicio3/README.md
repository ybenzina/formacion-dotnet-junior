# Semana 2 · Ejercicio 3: test básico con xUnit

**Rama:** `<alumno>/semana2-ej3` → PR hacia `<alumno>/integration`

Empieza cuando el PR del [ejercicio 2](../Ejercicio2/README.md) esté fusionado: este ejercicio añade tests a esa solución.

## Objetivo

Escribir y ejecutar una prueba unitaria con xUnit sobre una clase de lógica.

## Tareas

1. Desde `curso/Semana2/MyApp/`, crea el proyecto de tests y añádelo a la solución:

   ```bash
   dotnet new xunit -n MyApp.Core.Tests -o tests/MyApp.Core.Tests
   dotnet add tests/MyApp.Core.Tests reference src/MyApp.Core
   dotnet sln add tests/MyApp.Core.Tests
   ```

2. Añade `SaludoTests.cs`:

   ```csharp
   public class SaludoTests
   {
       [Fact]
       public void Saludar_DeberiaRetornarHolaNombre()
       {
           var svc = new ServicioSaludo();
           Assert.Equal("¡Hola, Maria!", svc.Saludar("Maria"));
       }
   }
   ```

3. Ejecuta `dotnet test` y comprueba que pasa.

## Entregables

- Proyecto `MyApp.Core.Tests` (`net10.0`) en `curso/Semana2/MyApp/tests/`, incluido en `MyApp.slnx`, con `SaludoTests`.
- `dotnet test` pasa en local y en el check **Build and analyze**. Pega el resumen de `dotnet test` en «Cómo se ha comprobado».

## Recursos

- [Prueba unitaria de código C# con dotnet test y xUnit](https://learn.microsoft.com/es-es/dotnet/core/testing/unit-testing-csharp-with-xunit)
- [`docs/Guia-xUnit-Intermedio.md`](../../../docs/Guia-xUnit-Intermedio.md)
