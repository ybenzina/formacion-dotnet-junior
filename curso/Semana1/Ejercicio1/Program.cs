// Consola de práctica en español, sin localización a otros idiomas.
#pragma warning disable CA1303

using Semana1.Ejercicio1;
// Muestra los dobles del 1 al 5, comprueba el límite de altura y presenta los datos de una figura.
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

foreach (int alturaCm in new[] { 12, 13 })
{
    if (alturaCm <= 12)
    {
        Console.WriteLine($"{alturaCm} cm: la figura cabe.");
    }
    else
    {
        Console.WriteLine($"{alturaCm} cm: la figura supera el límite.");
    }
}

// 3. Definición de clase simple
Console.WriteLine(new string('-', 40));
Console.WriteLine("3. Definición de clase simple");
Console.WriteLine(new string('-', 40));

Figura figura = new Figura("Cuervo", 12);
figura.MostrarDatos();

#pragma warning restore CA1303