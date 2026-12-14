// Ejecuta FizzBuzz del 1 al 100, prueba el factorial recursivo y muestra los primeros 20 primos.

// 1. FizzBuzz (1–100)
for (int i = 1; i <= 100; i++)
{
    Console.WriteLine(
        (i % 3 == 0 && i % 5 == 0) ? $"{i} -> FizzBuzz" :
        (i % 3 == 0) ? $"{i} -> Fizz" :
        (i % 5 == 0) ? $"{i} -> Buzz" :
        $"{i}"
    );
}

// 2. Factorial recursivo (`int Factorial(int n)`)
int Factorial(int n)
{
    if (n <= 1)
    {
        return 1;
    }
    return n * Factorial(n - 1);
}

Console.WriteLine($"Factorial(5) = {Factorial(5)}");
Console.WriteLine($"Factorial(-3) = {Factorial(-3)}");
Console.WriteLine($"Factorial(13) = {Factorial(13)}");
Console.WriteLine($"Factorial(20) = {Factorial(20)}");

// 3. Número primo (`bool EsPrimo(int n)
bool EsPrimo(int n)
{
    if (n < 2) return false;

    for (int i = 2; (long)i * i <= n; i++)
    {
        if (n % i == 0) return false;
    }
    return true;
}

Console.WriteLine($"¿Es 9 primo? {EsPrimo(9)}");
Console.WriteLine($"¿Es 36 primo? {EsPrimo(36)}");
Console.WriteLine($"¿Es 49 primo? {EsPrimo(49)}");
Console.WriteLine($"¿Es 47 primo? {EsPrimo(47)}");

// 3.1. Número primo (mostrar primeros 20)
// Encabezado de una consola de práctica en español, sin localización a otros idiomas. (para eliminar el Warning de traducción)
#pragma warning disable CA1303
Console.WriteLine();
Console.WriteLine("Primeros 20 números primos:");
#pragma warning restore CA1303

int encontrados = 0;
int candidato = 0;

while (encontrados < 20)
{
    if (EsPrimo(candidato))
    {
        Console.WriteLine(candidato);
        encontrados = encontrados + 1;
    }
    candidato++;
}