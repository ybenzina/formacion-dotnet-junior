namespace Semana1.Ejercicio1
{
    sealed class Figura
    {
        private readonly string nombre;
        private readonly int alturaCm;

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
}