# Semana 1 · Ejercicio 1 — Comparativa Java y C#

## Entorno

- Sistema operativo: macOS.
- Editor: Visual Studio Code.
- SDK de .NET: 10.0.405.
- Framework del proyecto: `net10.0`.

## Fragmentos traducidos de Java a C#

Partí de tres ejemplos de práctica en Java.

### 1. Bucle `for`

El bucle recorre los números del 1 al 5 y calcula el doble de cada uno.

```java
for (int numero = 1; numero <= 5; numero++) {
    int doble = numero * 2;
    System.out.println(doble);
}
```

Al traducirlo a C#, mantuve la estructura del `for` y sustituí
`System.out.println` por `Console.WriteLine`. Usé interpolación de cadenas
para mostrar tanto el número original como su doble.

### 2. Condicional `if/else`

El fragmento comprueba si una figura cumple el límite de altura de 12 cm.

```java
int alturaCm = 12;

if (alturaCm <= 12) {
    System.out.println("La figura cabe.");
} else {
    System.out.println("La figura supera el límite.");
}
```

Al traducirlo a C#, mantuve la condición `alturaCm <= 12` y sustituí
`System.out.println` por `Console.WriteLine`. El operador `<=` incluye
el caso de exactamente 12 cm.

### 3. Clase `Figura`

La clase guarda el nombre y la altura de una figura y muestra sus datos por consola.

```java
class Figura {
    private String nombre;
    private int alturaCm;

    public Figura(String nombre, int alturaCm) {
        this.nombre = nombre;
        this.alturaCm = alturaCm;
    }

    public void mostrarDatos() {
        System.out.println(nombre + " mide " + alturaCm + " cm.");
    }
}
```

Ejemplo de uso en Java:

```java
Figura figura = new Figura("Cuervo", 12);
figura.mostrarDatos();
```

En C# usé `string` para el nombre y conservé el constructor que recibe
el nombre y la altura. Renombré `mostrarDatos` a `MostrarDatos` siguiendo
la convención de C# para métodos públicos y usé interpolación de cadenas
para mostrar los datos con `Console.WriteLine`.

Las traducciones a C# están en [Program.cs](Program.cs) (bucle, condicional y uso de la clase) y [Figura.cs](Figura.cs) (definición de la clase).