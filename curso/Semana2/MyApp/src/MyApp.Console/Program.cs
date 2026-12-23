using MyApp.Core;

Console.WriteLine("¿Cómo te llamas?");
string? nombre = Console.ReadLine();

if (string.IsNullOrWhiteSpace(nombre))
{
    Console.WriteLine("¡ERROR! Debe introducir un nombre correcto");
    return;
}

ServicioSaludo servicioSaludo = new();
string saludo = servicioSaludo.Saludar(nombre);

Console.WriteLine(saludo);

