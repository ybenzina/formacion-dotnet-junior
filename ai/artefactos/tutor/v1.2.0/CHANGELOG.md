# Changelog — Tutor guide-learning

## v1.2.0 — propuesta (2026-11-30)

### Nuevas características

- **Categorización de dudas**: Detecta automáticamente si es concepto, sintaxis/API, lógica de negocio o testing, y responde con ejemplos específicos.
- **Enlaces a Microsoft Learn**: Ofrece enlaces contextualizados a [Microsoft Learn](https://learn.microsoft.com/dotnet) según la categoría de duda (conceptos de C#, .NET, arquitectura, testing).
- **Recusación explícita**: Si la duda no es de un ejercicio del curso o reto, indica gentilmente que el tutor no aplica allí.
- **Cierre estructurado de sesión**: Resume qué comprendiste, qué probarás a continuación, y qué dudas llevar a Yamel.

### Mejoras

- Respuestas más diferenciadas según tipo de duda.
- Mejor orientación hacia documentación oficial.
- Límites pedagógicos más explícitos.

### Validación

- Propuesta pendiente de validación y publicación desde la fuente.
- El [PR 16 de court-connect](https://github.com/DeemSoft/court-connect/pull/16) informa pruebas manuales en Copilot para T1, T3, T4, T7 y un caso propio. No aporta resultados de Claude Code.
- El PR 16 describe una instalación v1.1.0, pero los ficheros que contiene declaran v1.2.0. No se puede atribuir esa evidencia a una versión concreta hasta aclarar la discrepancia.
- Los casos nuevos T12-T14 están definidos en [pruebas.md](pruebas.md); su ejecución sigue pendiente.

### Notas

- **Fuente propuesta**: `ai/artefactos/tutor/v1.2.0` en `formacion-dotnet-junior`.
- El registro de hashes solo debe incluir ficheros v1.1.0 comprobados en el destino. El PR 16 contiene ficheros v1.2.0, por lo que no demuestra una instalación v1.1.0 en `court-connect`.
- No se registra ningún hash de instalación de `court-connect` hasta verificar la versión y medir los ficheros reales del destino.

---

## v1.1.0 (2026-10-30)

- Versión inicial: agente Copilot + skill Claude
- Ayuda gradual, sin resolver ejercicios
- Límites pedagógicos básicos
- Restricción a ramas feature/sdd-*
