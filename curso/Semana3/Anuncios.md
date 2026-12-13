> **Texto histórico.** Es el anuncio que se publicó en Discord en su día y no se actualiza. La referencia vigente son los `README.md` de la semana y de cada ejercicio, y [cómo se trabaja en el curso](../README.md). Si algo no coincide, manda el README.

# 📢 **Semana 3 – POO en C# y tests intermedios (xUnit)**

🎯 **Objetivos de la semana**
1. Consolidar POO en C# (clases, properties, encapsulación, excepciones, métodos).
2. Escribir y ejecutar tests intermedios con xUnit (`Fact`, `Theory`, `InlineData`).
3. Aplicar estilo de código con `.editorconfig` y revisar PROBLEMS en Visual Studio.

🛠️ **Tareas prácticas**

1. **Ejercicio 1 – Calculadora POO (OBLIGATORIO)**
   - Branch sugerida: `semana3-ej1`
   - Implementar `Calculadora` con operaciones básicas y avanzadas, encapsulación y tests `Theory` + `InlineData`.
   - Tests: casos felices y límites (división por cero -> excepción).
   - PR: `Semana3 – Calculadora POO`

2. **Ejercicio 2 – Gestor de Tareas (OBLIGATORIO)**
   - Branch sugerida: `semana3-ej2`
   - Implementar `Tarea` y `GestorTareas` con métodos para añadir, listar, eliminar, marcar completada.
   - Tests que verifiquen lógica principal.
   - PR: `Semana3 – Gestor de Tareas`

3. **Ejercicio 3 – Banco simple (OPCIONAL)**
   - Branch sugerida: `semana3-ej3`
   - Cuentas, transferencias y excepciones por saldo insuficiente.
   - PR opcional: `Semana3 – Banco simple`

4. **Ejercicio 4 – Juego 'Adivina el número' (OPCIONAL/Divertido)**
   - Branch sugerida: `semana3-ej4`
   - Implementar la lógica en clases y tests que simulen partidas.
   - PR opcional: `Semana3 – Juego Adivina`

   📚 **Recursos**
- Obligatorios esta semana:
  - Get started with C# – Parte 3: https://learn.microsoft.com/es-es/training/paths/get-started-c-sharp-part-3/
  - Get started with C# – Parte 4: https://learn.microsoft.com/es-es/training/paths/get-started-c-sharp-part-4/
- Opcionales:
  - Parte 5: https://learn.microsoft.com/es-es/training/paths/get-started-c-sharp-part-5/
  - Parte 6: https://learn.microsoft.com/es-es/training/paths/get-started-c-sharp-part-6/

📌 **Entregables**
- PR `Semana3 – Calculadora POO` (obligatorio)
- PR `Semana3 – Gestor de Tareas` (obligatorio)
- PR `Semana3 – Banco simple` (opcional)
- PR `Semana3 – Juego Adivina` (opcional)

👨‍🏫 **Autoevaluación**
- ¿Puedo explicar encapsulación y por qué es importante?
- ¿Sé escribir tests con `Theory` e `InlineData`?
- ¿He verificado la pestaña PROBLEMS y no hay errores?

---
Recuerda: antes de abrir PRs, ejecuta `dotnet build` y `dotnet test`, y pega la salida en la descripción del PR.
