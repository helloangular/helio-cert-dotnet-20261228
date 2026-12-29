FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY . .
RUN dotnet publish cert-dotnet.csproj -c Release -o /out
FROM mcr.microsoft.com/dotnet/aspnet:8.0-alpine
# Take the security fixes published after the base image was built.
RUN apk upgrade --no-cache
WORKDIR /app
COPY --from=build /out .
ENV ASPNETCORE_HTTP_PORTS=8080
EXPOSE 8080
USER app
ENTRYPOINT ["dotnet", "cert-dotnet.dll"]
