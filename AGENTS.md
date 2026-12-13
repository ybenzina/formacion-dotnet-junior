# Instrucciones comunes para asistentes de IA

Este archivo es la **única fuente** de instrucciones para cualquier asistente de IA en este repositorio (Claude, GitHub Copilot u otros). `CLAUDE.md` y `.github/copilot-instructions.md` solo apuntan aquí.

## Qué es este repositorio

- Repositorio `ybenzina/formacion-dotnet-junior`: **material de formación** en .NET (plan, enunciados, guías y scaffolds) y las ramas de los alumnos del curso.
- **Yamel** es el mentor y quien prepara el material. Los alumnos son **Driss**, que ya está en el reto CourtConnect, y **Adrián**, que hace el curso.
- `main` contiene **solo enunciados y material, nunca soluciones**. Cada alumno integra sus ejercicios del curso (`curso/`) en su rama `<alumno>/integration` (por ejemplo, `drissbego/integration` o `adrian/integration`), mediante PR desde una rama por ejercicio. El flujo para el alumno está en [`curso/README.md`](curso/README.md).
- El código del reto (`reto/`) vive en otro repositorio: `DeemSoft/court-connect`.
- Para revisar PR, Yamel usa `review-course` en los ejercicios del curso ([revisor del curso](ai/artefactos/revisor-curso/README.md)) y `review-challenge` en los del reto ([revisor del reto](ai/artefactos/revisor-reto/README.md)). Los alumnos tienen `guide-learning` (tutor) y `/check-pr` (autorrevisión), que sirven en los dos.

## Reglas

- **No resuelvas ejercicios.** Si te piden la solución de un enunciado, no la des: explica conceptos, haz preguntas y da pistas. Tampoco la tomes de la rama de otro alumno. Las reglas completas del modo tutor están en `docs/court-connect/plantilla-repo/AGENTS.md`.
- **Material del mentor:** cuando Yamel prepara material (scaffolds, ejemplos, guías, CI de referencia) puedes generar código, siempre que no sea la solución de un ejercicio abierto.
- **Ningún dato de clientes reales** ni de otros proyectos de DeemSoft. Datos siempre ficticios.
- **No introduzcas secretos** ni credenciales.
- **Inspecciona antes de modificar** y no sobrescribas trabajo existente.

## Convenciones

- Namespaces y ensamblados: `DeemSoft.<Producto>.<Capa>` (por ejemplo, `DeemSoft.CourtConnect.Domain`). Se declara una vez en el `Directory.Build.props` de la raíz, no en cada `.csproj`.
- Carpetas, ficheros `.csproj` y solución **sin** el prefijo de organización (`src/CourtConnect.Domain`, `CourtConnect.slnx`), para no alargar las rutas.
- Repositorios en minúsculas con guiones (`court-connect`).
- Documentación en español.
- El curso usa .NET 10 (LTS). La CI de las ramas `*/integration` genera una solución temporal con todos los `.csproj` (`.github/scripts/New-CourseSolution.ps1`): no hace falta mantener una solución en la raíz.
- Flujo de Git del material: ramas cortas (`docs/`, `chore/`, `feature/`, `fix/`) y Pull Request hacia `main` con la sección «Uso de IA». Los alumnos del curso usan `<alumno>/semanaN-ejM` hacia `<alumno>/integration`.
