# Revisor del curso · review-course

**v1.0.0 · draft.** Para Yamel: revisión de los PR de los ejercicios del curso (`curso/SemanaN/EjercicioM`) y borrador del feedback para el alumno. No sirve para el reto CourtConnect, que tiene su propio revisor ([`review-challenge`](../revisor-reto/README.md)), ni es el tutor. Las pruebas conversacionales siguen pendientes.

## Por qué un revisor aparte

`review-challenge` se apoya en el contexto del reto: rúbrica de niveles, reglas R1 a R8, issue con horas, «Comparación con IA», SDD, PR trampa y el repo `DeemSoft/court-connect`. Un PR del curso no tiene nada de eso: se evalúa solo contra el README de su ejercicio, va hacia la rama `<alumno>/integration` y su CI es informativa. Mezclar ambos contextos en un rol aumentaría el riesgo de exigir al curso criterios del reto. Las reglas comunes (solo lectura, notas privadas separadas de los comentarios, sin soluciones, cuenta del mentor) se mantienen iguales en los dos.

## Instalación y uso

Se instala en **`ybenzina/formacion-dotnet-junior`**, donde están los enunciados y los PR del curso.

| Herramienta | Fuente | Ruta instalada | Invocación |
| --- | --- | --- | --- |
| Copilot en VS Code | [Agente](v1.0.0/copilot/.github/agents/review-course.agent.md) | `.github/agents/review-course.agent.md` | Seleccionar `review-course` |
| Claude Code y VS Code Local | [Skill](v1.0.0/claude/.claude/skills/review-course/SKILL.md) | `.claude/skills/review-course/SKILL.md` | `/review-course` |

Conserva las cabeceras y compara [SHA-256](../../README.md#deriva-y-sha-256) con [el registro](../../REGISTRO.md). Una única copia del skill sirve para Claude y Local. No hay variante `.prompt.md`.

Indica número o URL del PR: `/review-course 54`. El revisor deduce semana y ejercicio de la ruta de los cambios y pregunta si no puede. Devuelve la tabla de criterios, checks, hallazgos con notas privadas separadas, comentarios propuestos (en línea o en el cuerpo de la revisión), lo que está bien y preguntas para comprobar la comprensión.

## Requisitos

- `gh` autenticado con lectura sobre `ybenzina/formacion-dotnet-junior`, incluidos los logs de Actions (`gh run view --log-failed`).
- Ninguna otra herramienta: no compila ni ejecuta el código del alumno.

## Límites

Las notas privadas pueden explicar una corrección o un problema del material; **no se pegan en el PR**. Los comentarios para el alumno son pistas, no soluciones. Yamel decide el veredicto. Un fallo de la CI se separa siempre de un fallo del ejercicio: si el log muestra un error de configuración o de otro ejercicio de la rama, no cuenta contra el PR.

Si `Anuncios.md` contradice el README del ejercicio o de la semana, mandan los README y la contradicción se señala como problema del material.

El agente dispone de `read`, `search` y `execute`, pero sus instrucciones limitan la ejecución a `gh` y `git` de lectura. **No es una barrera técnica:** mantén las aprobaciones de comandos y revisa cada ejecución. Como el repo es público, el alumno también tiene este fichero; por eso comprueba la cuenta de `gh` al empezar (salvaguarda de comportamiento, no de seguridad).

## Pruebas y mantenimiento

Ejecuta [los casos fijos](v1.0.0/pruebas.md) y uno propio en el agente de Copilot y el skill de Claude Code. Guarda salidas y herramienta/modelo reales. Instalar no equivale a certificar.

Las mejoras se proponen en esta fuente, con versión y CHANGELOG, antes de actualizar las copias. Formatos: los mismos que [el revisor del reto](../revisor-reto/README.md#pruebas-y-mantenimiento), contrastados el 30 de octubre de 2026.
