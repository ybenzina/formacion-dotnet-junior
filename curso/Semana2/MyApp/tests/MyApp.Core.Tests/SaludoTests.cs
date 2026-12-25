namespace MyApp.Core.Tests;

public class SaludoTests
{
    private readonly ServicioSaludo _servicioSaludo;

    public SaludoTests()
    {
        _servicioSaludo = new();
    }

    [Fact]
    public void Saludar_Maria_SaludoMaria()
    {
        string nombre = "Maria";
        string result = _servicioSaludo.Saludar(nombre);

        Assert.Equal("¡Hola, Maria!", result);
    }
}
