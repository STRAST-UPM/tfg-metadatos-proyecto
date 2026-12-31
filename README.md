# Generador de metadatos DCAT-AP

Herramienta web que recibe un archivo de datos y crea su ficha descriptiva (sus
*metadatos*) según DCAT-AP, el estándar europeo para describir datos.

Trabajo de Fin de Grado de Maya López Romero. Parte del generador de metadatos
de Pilar.

## Qué hace

- Recibe un archivo (CSV, JSON, XML, Excel...) o texto pegado.
- Genera los metadatos en JSON-LD, Turtle o RDF/XML.
- Comprueba si siguen las normas oficiales de DCAT-AP 3.0.1.

La generación con inteligencia artificial estará disponible más adelante.

## Cómo está montado

| Pieza | Qué hace | Dirección |
|---|---|---|
| front | La página web | http://localhost:3000 |
| back | Genera y valida los metadatos | http://localhost:8000/docs |
| db | Base de datos PostgreSQL. Preparada, todavía sin uso | localhost:5432 |
| pgadmin | Página para consultar la base de datos | http://localhost:5050 |

Cada pieza funciona en un contenedor de Docker. La web pide los metadatos al
back, y el back los devuelve.

El código está en otros dos repositorios:

- Back: https://github.com/STRAST-UPM/tfg-metadatos-back
- Front: https://github.com/STRAST-UPM/tfg-metadatos-front

## Cómo ponerlo en marcha

Hace falta tener instalado Docker.

1. Descarga este repositorio y entra en su carpeta:

   ```
   git clone https://github.com/STRAST-UPM/tfg-metadatos-proyecto.git
   cd tfg-metadatos-proyecto
   ```

2. Crea el archivo de credenciales a partir del ejemplo y cambia las
   contraseñas (en Linux y Mac, `cp` en lugar de `copy`):

   ```
   copy .env.example .env
   ```

3. Arranca:

   ```
   docker compose up -d
   ```

4. Abre http://localhost:3000. La bombilla debe estar amarilla.

Para pararlo: `docker compose down`. La base de datos se conserva.

Si Docker responde `denied` o `unauthorized`, las imágenes son privadas: inicia
sesión con `docker login ghcr.io` o constrúyelas como se explica a continuación.

## Para desarrollar (Windows)

Con los tres repositorios descargados en la misma carpeta, `tfg.bat` lo hace todo:

| Orden | Qué hace |
|---|---|
| `.\tfg.bat` | Arranca y abre la web |
| `.\tfg.bat construir` | Aplica los cambios del código y arranca |
| `.\tfg.bat parar` | Lo para todo |

Para publicar una versión nueva de las imágenes:

```
docker push ghcr.io/strast-upm/tfg-metadatos-back:latest
docker push ghcr.io/strast-upm/tfg-metadatos-front:latest
```

## Archivos

| Archivo | Para qué sirve |
|---|---|
| `docker-compose.yml` | Dice qué piezas hay y cómo se conectan |
| `.env.example` | Ejemplo de las credenciales. El `.env` real no se sube |
| `.\tfg.bat parar` | Lo para todo y cierra Docker Desktop |
| `apagar.bat` | Lo mismo, con doble clic |