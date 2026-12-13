// # Semana 1 - Ejercicio 1: Comparativa Java → C#

// 1. Bucle `for`
Console.WriteLine(new string('-', 40));
Console.WriteLine("Traducir 3 fragmentos de código Java a C#");
Console.WriteLine(new string('-', 40));
Console.WriteLine(new string('-', 40));
Console.WriteLine("1. Bucle `for`");
Console.WriteLine(new string('-', 40));

for (int numero = 1; numero <= 5; numero++)
{
    int doble = numero * 2;
    Console.WriteLine($"Número: {numero} Doble: {doble}");
}

// 2. Condicional if/else
Console.WriteLine(new string('-', 40));
Console.WriteLine("2. Condicional `if/else`");
Console.WriteLine(new string('-', 40));

int alturaCm = 12;

if (alturaCm <= 12)
{
    Console.WriteLine("La figura cabe.");
}
else
{
    Console.WriteLine("La figura supera el límite.");
}

// 3. Definición de clase simple
Console.WriteLine(new string('-', 40));
Console.WriteLine("3. Definición de clase simple");
Console.WriteLine(new string('-', 40));

Figura figura = new Figura("Cuervo", 12);
figura.MostrarDatos();
