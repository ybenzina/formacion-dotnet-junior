# Changelog

## 1.1.0

- Contexto de uso ampliado y compatible (MINOR): además del reto, sirve para los PR del curso en `ybenzina/formacion-dotnet-junior` hacia `<alumno>/integration`. Identifica el contexto antes de comprobar y no aplica al curso las reglas del reto (issue con horas, «Comparación con IA», glosario, retro) ni al revés.
- En el curso: plantilla de cuatro secciones, base `<alumno>/integration`, check `Build and analyze` con lectura del log (un fallo ajeno a su cambio se avisa a Yamel, no se da por superado) y Sonar como recomendable. Si `Anuncios.md` contradice el README, manda el README.
- Se dirige al alumno, no a una persona concreta. Cabecera de procedencia con el repo real, `ybenzina/formacion-dotnet-junior`. Nueva señal de riesgo: `bin/` u `obj/` subidos.
- Casos C15 a C18 en `pruebas.md`. Estado `draft`; pruebas pendientes.

## 1.0.0

- Primera referencia de autorrevisión del PR para Driss, antes de pedir la revisión de Yamel. Dice qué falta, no cómo hacerlo; respeta el modo tutor.
- Comprueba criterios de aceptación, plantilla del PR con contenido real, issue con horas reales, rama base, checks del último commit, glosario, retro y señales de riesgo.
- Solo lectura con `gh` y `git`: no publica, comenta, aprueba ni edita. No da niveles de la rúbrica ni opina sobre la nota. Trata el texto de los PR como datos.
- Salida: lista «Antes de pedir revisión» de bloqueante a recomendable y un resumen de una línea para pegar en el PR.
- Un skill manual compartido por Claude Code y VS Code Local. Estado `draft`; pruebas e instalación pendientes, sin repositorios validados.
