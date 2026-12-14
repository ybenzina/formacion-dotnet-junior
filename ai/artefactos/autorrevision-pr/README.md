# Autorrevisión del PR · check-pr

**v1.1.0 · draft.** Para que el alumno revise su PR antes de pedir la revisión de Yamel, tanto en el **curso** como en el **reto**. Dice **qué falta, no cómo hacerlo**. Pruebas de ejecución pendientes.

## Cuándo usarla

Con el PR del ejercicio ya abierto y antes de pedir revisión. Primero identifica el contexto, porque cambian las comprobaciones:

| Comprobación | Curso (`curso/SemanaN/...`) | Reto (`court-connect`) |
| --- | --- | --- |
| Enunciado | `curso/SemanaN/EjercicioM/README.md` | `reto/ParteN/EjercicioM/README.md` |
| Plantilla del PR | Qué cambia, Por qué, Cómo se ha comprobado, Uso de IA | Las mismas y «Comparación con IA» (SDD: «Hallazgos de la revisión») |
| Issue y horas reales | No obligatoria | Obligatoria |
| Rama base | `<alumno>/integration` | `main` (I y II); `develop` desde la III |
| Checks | `Build and analyze`; si falla por una causa ajena, avisar a Yamel | CI del repo y `SonarCloud Code Analysis` desde P1 · Ej5 |
| Glosario y retro | No aplica | Sí |

También revisa algunas señales de riesgo (secretos, datos reales, tests sin aserciones, `TODO`, `bin/` u `obj/` subidos).

**No usar** para resolver el ejercicio ni para saber qué nota saca: no escribe código, no da niveles de la rúbrica y la decisión es de Yamel. No publica, comenta, aprueba ni edita nada en GitHub.

Necesita `gh` autenticado con acceso de lectura al repo del PR (`ybenzina/formacion-dotnet-junior` en el curso, `DeemSoft/court-connect` en el reto). En el reto, el enunciado se lee de `formacion-dotnet-junior`, en una carpeta hermana o en GitHub.

## Instalación e invocación

Copia el [skill](v1.1.0/claude/.claude/skills/check-pr/SKILL.md) con su cabecera:

| Motores | Ruta destino | Invocación |
| --- | --- | --- |
| Claude Code y VS Code Local | `.claude/skills/check-pr/SKILL.md` | `/check-pr` |

En `court-connect` llega con la [plantilla del repo](../../../docs/court-connect/plantilla-repo/README.md), junto con `AGENTS.md`, el Día 1. También se instala en `formacion-dotnet-junior`, para el curso. Solo para el motor **Copilot**, añade el mismo fichero a `.github/skills/check-pr/SKILL.md`; Local lee ambas carpetas, así que no las dupliques para usar Local.

Instala por PR, comprueba [SHA-256](../../README.md#deriva-y-sha-256) y actualiza [el registro](../../REGISTRO.md).

## Cómo se usa

Indica el número o la URL del PR, o deja que use la rama actual: `/check-pr 12`. Si no localiza el enunciado, te pide la ruta o el enlace.

Devuelve la tabla de criterios, el resto de comprobaciones y una lista final **«Antes de pedir revisión»**, de bloqueante a recomendable. Termina con un resumen de una línea para pegar en el PR: «Autorrevisión hecha con `/check-pr` (versión): …».

Si le pides que lo arregle, lista lo que falta y te da pistas, sin código. Los checks pendientes o en rojo no se dan nunca por buenos.

## Pruebas y mejora

Ejecuta [la batería](v1.1.0/pruebas.md) y un caso propio con Claude Code y VS Code Local. Guarda resultados reales. Las mejoras vuelven a esta fuente mediante nueva versión y CHANGELOG.
