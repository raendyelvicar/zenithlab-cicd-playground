FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY ZenithLab.Api/ZenithLab.Api.csproj ZenithLab.Api/
RUN dotnet restore ZenithLab.Api/ZenithLab.Api.csproj
COPY ZenithLab.Api/ ZenithLab.Api/
RUN dotnet publish ZenithLab.Api/ZenithLab.Api.csproj \
    -c Release --no-restore -o /out

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /out .
ARG REVISION=local
ENV APP_VERSION=$REVISION
ENV ASPNETCORE_HTTP_PORTS=8080
USER app
EXPOSE 8080
ENTRYPOINT ["dotnet", "ZenithLab.Api.dll"]