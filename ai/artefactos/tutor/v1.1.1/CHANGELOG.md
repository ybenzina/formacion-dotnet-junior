# Changelog

## 1.1.1

- Corrección (PATCH): la cabecera de procedencia nombra el repo real, `ybenzina/formacion-dotnet-junior`; `DeemSoft/formacion-dotnet-junior` no existe.
- Precisa el contexto del curso, que ya declaraba la 1.1.0: el README del ejercicio y el de la semana, junto con `curso/README.md`, mandan sobre un `Anuncios.md` que los contradiga; en el curso se usan las guías de `docs/` en lugar de un glosario; y la comparación con IA se anota en «Uso de IA», porque la plantilla del curso no tiene «Comparación con IA».
- Casos T15 y T16 en `pruebas.md`. Se saltan T12 a T14, que usa la propuesta v1.2.0 de la rama `chore/demo-sdd`, para que no choquen al integrarla. Sin cambios en la ayuda gradual, los límites ni la exclusión de `feature/sdd-*`. Estado `refined`; pruebas pendientes.

## 1.1.0

- Contexto de uso ampliado y compatible (MINOR): además del reto, sirve para los ejercicios del curso (`curso/SemanaN/...`).
- El enunciado, «Antes de empezar» y el glosario se buscan según el contexto: curso, reto o repo `court-connect`. Si no hay glosario, lo dice.
- Sin cambios en la ayuda gradual, la comparación con IA ni la exclusión de `feature/sdd-*`, que solo afecta al reto.
- Nuevo caso T11 en `pruebas.md`: duda de un ejercicio del curso en el repo de formación. Se instala también en `formacion-dotnet-junior`. Estado `refined`; pruebas pendientes.

## 1.0.0

- Primera referencia del modo tutor: preguntas, pistas graduales y fragmentos mínimos ajenos al dominio del ejercicio.
- Agente Copilot con herramientas de lectura y un skill manual compartido por Claude Code y VS Code Local.
- Condiciones explícitas para comparar, exclusión de ramas SDD y batería de casos negativos y de varios turnos.
- Estado `refined` editorial. Pruebas conversacionales e instalación pendientes; sin certificación ni repositorios validados.
