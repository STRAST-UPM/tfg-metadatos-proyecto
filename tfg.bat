@echo off
rem Arranca, reconstruye o para el TFG
rem   tfg.bat            arranca todo y abre la web
rem   tfg.bat construir  reconstruye las imagenes con el codigo actual y arranca
rem   tfg.bat parar      para todo (la base de datos se conserva)

setlocal
cd /d "%~dp0"

set "BACK=ghcr.io/strast-upm/tfg-metadatos-back:latest"
set "FRONT=ghcr.io/strast-upm/tfg-metadatos-front:latest"

where docker >nul 2>nul || (
  echo No se encuentra Docker. Instala Docker Desktop o abre una ventana nueva.
  pause
  exit /b 1
)

if /i "%~1"=="parar" (
  docker info >nul 2>nul || (
    echo Docker ya estaba cerrado. No hay nada que apagar.
    timeout /t 3 >nul
    exit /b
  )
  docker compose down
  echo Cerrando Docker Desktop...
  docker desktop stop
  exit /b
)

rem Si Docker Desktop esta cerrado, lo abre y espera
docker info >nul 2>nul || (
  echo Abriendo Docker Desktop...
  docker desktop start || (
    echo No se ha podido abrir. Abre Docker Desktop a mano y repite.
    pause
    exit /b 1
  )
)

rem Construye si se pide o si falta alguna imagen
set "CONSTRUIR="
if /i "%~1"=="construir" set "CONSTRUIR=1"
docker image inspect %BACK% >nul 2>nul || set "CONSTRUIR=1"
docker image inspect %FRONT% >nul 2>nul || set "CONSTRUIR=1"

if defined CONSTRUIR (
  docker build -t %BACK% ..\tfg-metadatos-back || (
    echo Ha fallado la construccion del back.
    pause
    exit /b 1
  )
  docker build -t %FRONT% ..\tfg-metadatos-front || (
    echo Ha fallado la construccion del front.
    pause
    exit /b 1
  )
)

docker compose up -d || (
  echo No se han podido arrancar los servicios.
  pause
  exit /b 1
)

echo Esperando a que responda el back...
for /l %%i in (1,1,30) do (
  curl -s -f -o nul http://localhost:8000/health && (
    start "" http://localhost:3000
    exit /b 0
  )
  timeout /t 1 /nobreak >nul
)

echo El back no responde. Revisa: docker compose logs back
pause
exit /b 1