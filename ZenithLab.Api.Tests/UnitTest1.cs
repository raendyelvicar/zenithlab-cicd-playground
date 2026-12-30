using Xunit;
public class CalculatorTests
{
    [Fact]
    public void AddsTwoIntegers()
    {
        Assert.Equal(6, Calculator.Add(2, 3));
    }
}