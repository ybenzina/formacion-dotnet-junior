# Semana 3 · Ejercicio 3: banco simple (opcional)

**Rama:** `<alumno>/semana3-ej3` → PR hacia `<alumno>/integration`

## Objetivo

Modelar `CuentaBancaria` y sus subclases `CuentaAhorro` y `CuentaCorriente`, con las operaciones `Ingresar`, `Retirar` y `Transferir`. Practicar herencia, encapsulación y excepciones.

## Tareas

1. Clases con una encapsulación adecuada: el saldo no se modifica desde fuera sin pasar por las operaciones.
2. `Retirar` lanza una excepción si el saldo es insuficiente.
3. Tests de transferencias y de los casos de error.

## Entregables

- Biblioteca `Banco` en `curso/Semana3/Ejercicio3/src/Banco/`.
- Tests en `curso/Semana3/Ejercicio3/tests/Banco.Tests/`.
- Proyectos en `net10.0`; `dotnet test` pasa y su resumen está en «Cómo se ha comprobado».
