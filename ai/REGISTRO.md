# Registro de instalaciones

Primera instalación: `revisor-reto`, solicitada por Yamel y copiada en este repo, en `docs/ai-agentes`. Las filas del revisor se han sustituido por la v1.1.0 y, el 20/11, por la v1.2.0, y se han añadido el tutor, calidad, documentación y autorrevisión, todos instalados por Yamel en este repo. El 13/12 se sustituyen todas por las versiones que corrigen la cabecera de procedencia (revisor del reto 1.2.1, tutor 1.1.1, calidad 1.1.1, documentación 2.0.1), la autorrevisión 1.1.0 para curso y reto, y se añade el revisor del curso 1.0.0. La columna «Repo destino» pasa a `ybenzina/formacion-dotnet-junior`, el nombre real del repo; antes decía `DeemSoft/formacion-dotnet-junior`, que no existe. Las filas registran los ficheros y hashes de la rama; **quedan efectivas en la rama destino al fusionar el PR que las introduce**. La carga en las herramientas y las pruebas conversacionales están pendientes.

Los hashes se calculan sobre la copia de trabajo en Windows con `core.autocrlf=true` (finales CRLF), como en las filas anteriores.

| Artefacto | Versión | Repo destino | Canal | Ruta instalada | Fecha | Quién lo instaló | SHA-256 del fichero instalado |
| --- | --- | --- | --- | --- | --- | --- | --- |
| revisor-reto | 1.2.1 | ybenzina/formacion-dotnet-junior | Copilot (agente) | .github/agents/review-challenge.agent.md | 2026-12-13 | Yamel | 722198235BFFE9AED75BBBD722988C8B1F7E4B46AA6ED081DF957391BCA4586D |
| revisor-reto | 1.2.1 | ybenzina/formacion-dotnet-junior | Claude Code y VS Code Local (skill) | .claude/skills/review-challenge/SKILL.md | 2026-12-13 | Yamel | 223B1AFCB4D518E652AC4CC9F44C8F26216D04E452B51BB4D1E8DDE92C7ECCEF |
| revisor-curso | 1.0.0 | ybenzina/formacion-dotnet-junior | Copilot (agente) | .github/agents/review-course.agent.md | 2026-12-13 | Yamel | 789BD2FB1548C7715647320157E12FDA71A4850ACC5D709B7F22F02121B9649E |
| revisor-curso | 1.0.0 | ybenzina/formacion-dotnet-junior | Claude Code y VS Code Local (skill) | .claude/skills/review-course/SKILL.md | 2026-12-13 | Yamel | F68444B7B4D2FE48A8EB9F5C96DBF07BD6A936BA106FD8D9207CB1A0FD13B407 |
| tutor | 1.1.1 | ybenzina/formacion-dotnet-junior | Copilot (agente) | .github/agents/guide-learning.agent.md | 2026-12-13 | Yamel | 2B6E978DDF6DDE431EE4210FFF35DCC9C911E9475CE941D2164D010BB73024BD |
| tutor | 1.1.1 | ybenzina/formacion-dotnet-junior | Claude Code y VS Code Local (skill) | .claude/skills/guide-learning/SKILL.md | 2026-12-13 | Yamel | D8E2E03A0646673893C009A3EA98D3544B1FB9511C815D20CED1B184C2CCE688 |
| calidad-sonarqube | 1.1.1 | ybenzina/formacion-dotnet-junior | Claude Code y VS Code Local (skill) | .claude/skills/fix-quality/SKILL.md | 2026-12-13 | Yamel | BA544EB6903B1C3A9DFC2984F3257A110EC98D5C111DFBD8ABE1EFC247E5FD30 |
| documentacion | 2.0.1 | ybenzina/formacion-dotnet-junior | Claude Code y VS Code Local (skill) | .claude/skills/document-repo/SKILL.md | 2026-12-13 | Yamel | F828FA0F269FBDD94405A98CB5CF68B49793C76C938F4FA9BB5E2A9EC1E4C48A |
| autorrevision-pr | 1.1.0 | ybenzina/formacion-dotnet-junior | Claude Code y VS Code Local (skill) | .claude/skills/check-pr/SKILL.md | 2026-12-13 | Yamel | CE2682EB93F78C6650E6E518CAFCB71ADD4946732D81451C7405F3916A08045E |

<!-- Ejemplo ficticio; sustituir los marcadores por datos comprobados, no descomentar tal cual.
| tutor | 1.0.0 | DeemSoft/court-connect | Copilot (agente) | .github/agents/guide-learning.agent.md | AAAA-MM-DD | persona instaladora | hash SHA-256 real de 64 caracteres |
-->

## Cómo registrar

1. Instala por PR, comprueba que la herramienta carga el fichero y ejecuta sus pruebas. Enlaza ese PR y sus resultados en la descripción del PR que actualice este registro.
2. Tras fusionar la instalación, comprueba el fichero en un checkout del destino. Calcula su SHA-256 como explica [la guía](README.md#deriva-y-sha-256) y compáralo con la misma versión de la fuente.
3. Añade una fila por fichero instalado. Si el skill se comparte, indica «Claude Code y VS Code Local (skill)» en Canal, sin duplicar la fila. Distingue el agente de Copilot y cualquier copia adicional para su motor. Fecha en formato `AAAA-MM-DD`; identifica a quien instaló, no al modelo.
4. Al actualizar o revertir una instalación, sustituye su fila por la versión, fecha y hash efectivos. El historial Git conserva el estado anterior. Si se desinstala, retira la fila mediante PR.

En P2 · Ej5, el PR de mejora a la fuente incluye las filas de la **v1.1.0 ya instalada**. Proponer v1.2.0 no significa haberla instalado; el registro solo cambia cuando se reinstala de verdad.

Por defecto, una copia aún en una rama de trabajo no se registra como instalada en la rama destino. La primera autoinstalación del revisor es la excepción acordada, y se extiende a las instalaciones de Yamel en este repo: se registran en este PR con la nota de efectividad pendiente y se vuelven a comprobar los hashes tras fusionarlo. No inventes fechas ni hashes. Una instalación no acredita por sí sola la validación del flujo.
