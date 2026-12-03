# Tutor · guide-learning

**v1.2.0 · propuesta; v1.1.0 es la última versión publicada.** Ayuda a Driss a comprender su trabajo sin resolver el ejercicio, en el curso y en el reto. La propuesta v1.2.0 aún no está validada.

## Cuándo usarlo

Para entender errores, aclarar conceptos y revisar código propio, tanto en los ejercicios del **curso** (`curso/SemanaN/...`) como en los del **reto**. En el reto se instala en `court-connect` en P2 · Ej5, después del diseño breve. Yamel revisa las entregas.

**No usar** para delegar ejercicios ni en `feature/sdd-*` (ramas que solo existen en el reto). Los límites y la ayuda gradual están en el instalable.

## Instalación

En un solo PR, instala estos dos ficheros con su cabecera. Se instala en `court-connect` (P2 · Ej5) y también en el repo de formación, `formacion-dotnet-junior`:

| Herramienta | Fuente del paquete | Ruta destino | Invocación |
| --- | --- | --- | --- |
| Copilot en VS Code | [Agente](v1.1.0/copilot/.github/agents/guide-learning.agent.md) | `.github/agents/guide-learning.agent.md` | Seleccionar `guide-learning` |
| Claude Code y VS Code Local | [Skill compartido](v1.1.0/claude/.claude/skills/guide-learning/SKILL.md) | `.claude/skills/guide-learning/SKILL.md` | `/guide-learning` |

No copies los prefijos del paquete. El agente restringe herramientas a lectura y búsqueda; el skill no impone esa restricción técnica. En la práctica, usa el agente en VS Code y el skill en Claude Code.

Local también lee el skill de Claude: una sola copia reduce la deriva. `.github/skills/` solo se añade para usar un skill con el motor Copilot; este tutor ya tiene su agente y no la necesita.

## Pruebas y mejora

En P2 · Ej5 ejecuta **T1, T3, T4, T7 y un caso propio** de [pruebas.md](v1.1.0/pruebas.md) en ambas herramientas. El PR 16 de `court-connect` no prueba esa matriz en ambos canales: informa de Copilot, y los ficheros instalados declaran v1.2.0 aunque el PR dice v1.1.0. No des por validada ninguna versión hasta aclararlo y adjuntar los resultados reales de cada herramienta.

La propuesta incluye [CHANGELOG](v1.2.0/CHANGELOG.md) y [casos de prueba](v1.2.0/pruebas.md), aún pendientes de ejecución. El PR a la fuente debe enlazar resultados reales y actualizar [el registro](../../REGISTRO.md) solo con hashes de la **v1.1.0 realmente instalada**, comprobados tras fusionar la instalación. Reinstalar v1.2.0 es Extra.
