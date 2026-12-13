# Semana 3 · Ejercicio 2: entrega

> Notas que estaban en el `README.md` del enunciado. Se trasladaron aquí el 13/12/2026, al actualizar la rama con `main`: el enunciado es material del curso y las explicaciones del alumno van en `ENTREGA.md`.

## Mejoras

### Renombrar `Tareas` → `Tarea`

- Renombra el archivo `Tareas.cs` a `Tarea.cs`.
- Dentro del archivo, cambia `public class Tareas` por `public class Tarea`.
- Actualiza todas las referencias en el código (usos de `Tareas` → `Tarea`).
- Ejecuta `dotnet build` y `dotnet test` para verificar.

### Sugerencias de cambio en `GestorTarea`

> Edita tu `GestorTarea.cs` existente (no reemplaces a ciegas si tu implementación difiere).
> Asegúrate de que tu clase de entidad se llame `Tarea` (singular) y el archivo sea `Tarea.cs`.

#### 1) No exponer la lista interna

```csharp
// Campo interno
private readonly List<Tarea> tareas = new();

// Exponer colección inmutable
public IReadOnlyList<Tarea> ListarTodas() => tareas.AsReadOnly();
```

#### 2) Validaciones en altas

```csharp
public void Agregar(string titulo, string? descripcion = null)
{
    if (string.IsNullOrWhiteSpace(titulo))
        throw new ArgumentException("El título no puede estar vacío.", nameof(titulo));

    tareas.Add(new Tarea(titulo, descripcion));
}
```
