// Certification test service. No secret, no AWS call.
var app = WebApplication.CreateBuilder(args).Build();
app.MapGet("/", () => new { service = "cert-dotnet", ok = true });
app.MapGet("/health", () => new { status = "healthy" });
app.Run();
