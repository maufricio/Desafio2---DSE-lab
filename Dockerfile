# Usa la imagen base oficial de .NET SDK 8.0
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

# Establece el directorio de trabajo dentro del contenedor
WORKDIR /app

# Copia el archivo .csproj y restaura las dependencias
COPY LibraryApp.csproj ./ 
RUN dotnet restore

# Copia el resto del código de la aplicación
COPY . ./ 

# Compila la aplicación
RUN dotnet publish -c Release -o out

# Usa una imagen más ligera para la fase de ejecución
FROM mcr.microsoft.com/dotnet/aspnet:8.0

# Establece el directorio de trabajo en el contenedor
WORKDIR /app

# Establece la variable de entorno para el entorno de desarrollo
ENV ASPNETCORE_ENVIRONMENT=Development

# Copia los archivos compilados desde la etapa de construcción
COPY --from=build /app/out .

# Expone el puerto en el que la aplicación se ejecutará
EXPOSE 80

# Establece el punto de entrada
ENTRYPOINT ["dotnet", "LibraryApp.dll"]