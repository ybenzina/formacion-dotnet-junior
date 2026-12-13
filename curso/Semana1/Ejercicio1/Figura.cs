class Figura
{
    private string nombre;
    private int alturaCm;

    public Figura(string nombre, int alturaCm)
    {
        this.nombre = nombre;
        this.alturaCm = alturaCm;
    }

    public void MostrarDatos()
    {
        Console.WriteLine($"{nombre} mide {alturaCm} cm.");
    }
}