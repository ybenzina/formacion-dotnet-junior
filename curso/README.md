# Curso de C# y .NET

Seis semanas de C# y .NET para quien ya programa en otro lenguaje (Java, JavaScript/TypeScript, Python…). Al terminarlo empieza el [reto CourtConnect](../reto/Parte1/README.md).

Lee esta página antes de empezar: explica cómo se trabaja y se entrega en todas las semanas.

## Dónde está cada cosa

- `curso/SemanaN/README.md`: objetivos y ejercicios de la semana.
- `curso/SemanaN/EjercicioM/README.md`: **el enunciado**. Sus tareas y entregables son lo que se revisa.
- `curso/SemanaN/Anuncios.md`: el texto que se publicó en Discord en su día. Si contradice un README, **manda el README**; avisa a Yamel de la contradicción.
- `docs/`: guías de apoyo (`ResumenSintaxis.md`, `SemanaN-Referencia.md`, `LINQ-QuickRef.md`…).

## Antes de empezar

1. **SDK de .NET 10** (LTS, con soporte hasta el 14/11/2028). Comprueba que `dotnet --list-sdks` muestra una versión `10.0.x`. Los proyectos nuevos usan `<TargetFramework>net10.0</TargetFramework>`.
2. **Editor:** VS Code con la extensión C# Dev Kit, o Visual Studio 2026.
3. **Git** configurado con tu nombre y correo, y acceso al repositorio [`ybenzina/formacion-dotnet-junior`](https://github.com/ybenzina/formacion-dotnet-junior) como colaborador (te lo da Yamel).
4. **Tu rama de integración:** Yamel crea `<alumno>/integration` desde `main`. `<alumno>` es el prefijo que acordéis (por ejemplo, `adrian`). Clona el repo y cámbiate a ella.

## Cómo se trabaja

`<alumno>/integration` es **tu rama de desarrollo**: ahí se van integrando tus ejercicios revisados. Cada alumno tiene la suya, así nadie pisa el trabajo de otro.

1. Abre un **issue** para el ejercicio desde su plantilla y asígnatelo (ver [Issues](#issues)).
2. Crea una rama desde tu integración actualizada: `<alumno>/semanaN-ejM` (por ejemplo, `adrian/semana1-ej2`).
3. Trabaja con commits pequeños y con sentido (uno por tarea, mejor que uno al final).
4. Sube la rama y abre un **Pull Request hacia `<alumno>/integration`**. Nunca hacia `main` ni hacia la rama de otro alumno.
5. Rellena la plantilla del PR: **Qué cambia**, **Por qué** (con `Closes #N` para enlazar el issue), **Cómo se ha comprobado** y **Uso de IA**.
6. Antes de pedir revisión, comprueba que compila y que los tests pasan en local, y pasa `/check-pr` (ver más abajo).
7. Yamel revisa el PR en GitHub. Cuando esté aprobado, lo fusionas y cierras el issue.

Si un enunciado antiguo dice «PR hacia `main`», «`git init`» o «crea tu repositorio», aplica este flujo: el repo y tu rama ya existen.

`main` solo tiene enunciados y material. Cuando cambie, Yamel lleva esos cambios a tu rama de integración. Tráelos tú a las ramas de los ejercicios que tengas abiertos: `git switch <alumno>/integration`, `git pull`, y en cada rama de ejercicio, `git merge <alumno>/integration` y `git push`.

### Issues

- Cada alumno crea **sus propios issues**: *New issue* → elige la plantilla del ejercicio → asígnatelo. Las plantillas ya ponen la etiqueta de la semana (`Semana1`…`Semana6`, y `opcional` en los ejercicios opcionales).
- Al abrirlo, apunta en el issue cuántas horas crees que te llevará el ejercicio y, al cerrarlo, las reales. No cuenta para la revisión: sirve para aprender a estimar y para ajustar la duración del curso, igual que se hace en el reto.
- Los issues cerrados que ya existen son de cuando otros alumnos hicieron el curso: no los reutilices.
- `Closes #N` en el PR **enlaza** el issue, pero GitHub solo lo cierra solo cuando el PR se fusiona en `main`. Como tus PR van a tu rama de integración, ciérralo tú al fusionar.

## La CI

Cada push o PR hacia una rama `*/integration` que toque código lanza el check **Build and analyze**:

- Genera una solución temporal con **todos** los `.csproj` de la rama. No tienes que mantener una solución en la raíz: basta con que cada ejercicio tenga su proyecto.
- Compila, ejecuta los tests y analiza el código con SonarQube Cloud.
- En un PR, SonarQube analiza solo lo que cambia tu PR. Su *quality gate* exige cobertura de tests en el código nuevo, salvo en los `Program.cs` de consola y en los ejercicios donde los tests no son obligatorios (semana 1, ejercicio 2 de la semana 2, cuyos tests llegan en el ejercicio 3, y ejercicio 4 de la semana 4). Los ejercicios que parten de una copia de otro anterior no cuentan como código duplicado.

Si se pone en rojo, abre el log del check y busca el primer error. Si es de tu código, corrígelo. Si no lo entiendes o parece ajeno a tu cambio, avisa a Yamel en el PR. Los avisos de Sonar y del `.editorconfig` son sugerencias para aprender, no bloqueos, salvo que el enunciado diga otra cosa.

## Ayudas de IA

Puedes usar IA, y se espera que lo cuentes en «Uso de IA» del PR. **Nadie te da la solución**: los asistentes del repo están configurados para orientarte, no para hacer el ejercicio.

- **`guide-learning`** (agente de Copilot o `/guide-learning` en Claude Code): tutor para dudas de conceptos, errores o tu propio código.
- **`/check-pr`**: autorrevisión del PR antes de pedir revisión. Te dice qué falta, no cómo hacerlo.

## Semanas

| Semana | Tema |
| --- | --- |
| [1](Semana1/README.md) | C# frente a otros lenguajes, entorno y Git |
| [2](Semana2/README.md) | Git avanzado, solución multiproyecto y primeros tests |
| [3](Semana3/README.md) | POO en C# y tests intermedios con xUnit |
| [4](Semana4/README.md) | Asincronía y multihilo |
| [5](Semana5/README.md) | Tasks, threads y sincronización |
| [6](Semana6/README.md) | Colecciones concurrentes, LINQ y pipelines |
