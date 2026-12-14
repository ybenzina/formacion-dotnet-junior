# Semana 2 · Ejercicio 1: Git avanzado

**Rama:** `<alumno>/semana2-ej1` → PR hacia `<alumno>/integration`

## Objetivo

Practicar `git rebase -i` para dejar un historial limpio antes de pedir revisión.

## Tareas

1. Crea la rama desde tu `<alumno>/integration` actualizada.
2. Crea `curso/Semana2/Ejercicio1/ENTREGA.md` con la fecha y el texto «Hola Mundo .NET».
3. Haz **al menos tres commits** pequeños sobre ese fichero (por ejemplo, una corrección de una errata en un commit aparte).
4. Combina los commits triviales con `git rebase -i <alumno>/integration` y deja mensajes claros.
5. Si ya habías subido la rama, el rebase cambia su historial: súbela con `git push --force-with-lease`. Solo se hace en **tu** rama de ejercicio, nunca en `<alumno>/integration`.
6. Abre el PR. En «Cómo se ha comprobado», pega `git log --oneline` de antes y de después del rebase.

## Entregables

- `curso/Semana2/Ejercicio1/ENTREGA.md` con la fecha y «Hola Mundo .NET».
- PR con el historial ya reorganizado y el antes y el después de `git log --oneline` en la descripción.

No modifiques el `README.md` de la raíz ni este enunciado: son material del curso y chocarían cuando Yamel actualice tu rama.

## Recursos

- [Git: reescribiendo la historia](https://git-scm.com/book/es/v2/Herramientas-de-Git-Reescribiendo-la-Historia)
- [Git: reorganizar el trabajo realizado (rebase)](https://git-scm.com/book/es/v2/Ramificaciones-en-Git-Reorganizar-el-Trabajo-Realizado)
