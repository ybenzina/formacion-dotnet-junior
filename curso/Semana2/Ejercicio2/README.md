# Semana 2 · Ejercicio 2: solución .NET multiproyecto

**Rama:** `<alumno>/semana2-ej2` → PR hacia `<alumno>/integration`

## Objetivo

Crear una solución .NET con una biblioteca de lógica y una aplicación de consola que la usa.

## Tareas

1. En `curso/Semana2/MyApp/`, crea la solución `MyApp` (`dotnet new sln`) con:
   - `src/MyApp.Core/`: biblioteca de clases.
   - `src/MyApp.Console/`: aplicación de consola con referencia a `MyApp.Core`.
2. En `MyApp.Core`, implementa `ServicioSaludo.Saludar(string nombre)`, que devuelve `"¡Hola, {nombre}!"`.
3. En `MyApp.Console`, pide el nombre al usuario y muestra el saludo.
4. Haz commits coherentes (por ejemplo: estructura, servicio, consola).

Estructura esperada:

```text
curso/Semana2/MyApp/
  MyApp.slnx
  src/
    MyApp.Core/
    MyApp.Console/
  tests/          (lo llenarás en el ejercicio 3)
```

## Entregables

- Solución `MyApp` en `curso/Semana2/MyApp/`, con los dos proyectos en `net10.0` y la referencia de la consola a `Core`.
- `dotnet build` y `dotnet run --project src/MyApp.Console` funcionan desde `curso/Semana2/MyApp/`. Indícalo en «Cómo se ha comprobado».

La CI no usa tu `MyApp.slnx`: genera su propia solución con todos los proyectos de la rama. Tu solución sirve para trabajar en local y en el editor.

## Recursos

- [Creación de una biblioteca de clases .NET](https://learn.microsoft.com/es-es/dotnet/core/tutorials/library-with-visual-studio-code)
- [`docs/Semana2-Referencia.md`](../../../docs/Semana2-Referencia.md)
