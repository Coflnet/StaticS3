FROM mcr.microsoft.com/dotnet/sdk:10.0-noble@sha256:20ea3ff66cb468380b277c332b64cf816a385e44179a11f43fbd9385de4b0f60 AS build
WORKDIR /build
COPY "StaticS3.csproj" .
RUN dotnet restore -p:Configuration=Release
COPY . .
RUN dotnet publish "StaticS3.csproj" -c Release -o /app

FROM mcr.microsoft.com/dotnet/aspnet:10.0-noble@sha256:482bca7e7729e4a3231f67968b91a9ae167943e8d9f1c9b3e8f4ec0216c3afeb
WORKDIR /app
COPY --from=build /app .
ENV ASPNETCORE_URLS=http://+:8000
USER 1000
ENTRYPOINT ["dotnet", "StaticS3.dll", "--hostBuilder:reloadConfigOnChange=false"]
