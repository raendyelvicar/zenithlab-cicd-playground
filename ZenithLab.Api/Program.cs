var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
app.MapGet("/health", () => Results.Ok(new { status = "ok" }));
app.MapGet("/version", () => Results.Ok(new {
    version = Environment.GetEnvironmentVariable("APP_VERSION")
              ?? "local"
}));
app.MapGet("/sum/{a:int}/{b:int}", (int a, int b) =>
    Results.Ok(Calculator.Add(a, b)));
app.Run();

public static class Calculator
{
    public static int Add(int a, int b) => a + b;
}