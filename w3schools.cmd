@echo off
setlocal
cd /d "%~dp0"

if "%~1"=="" goto help
if /I "%~1"=="help" goto help
if /I "%~1"=="up" goto up
if /I "%~1"=="psql" goto psql
if /I "%~1"=="down" goto down
if /I "%~1"=="logs" goto logs
if /I "%~1"=="reset" goto reset
if /I "%~1"=="reset-all" goto resetall

echo Unknown command: %~1
echo.
goto help

:help
echo   up           Start Postgres and pgAdmin
echo   psql         Open psql in the w3schools database
echo   down         Stop Postgres and pgAdmin
echo   logs         Follow container logs
echo   reset        Delete only the practice database and load it again
echo   reset-all    Delete the database and pgAdmin data, then start again
echo.
echo pgAdmin   http://127.0.0.1:5050
echo Login     admin@w3schools.local / admin
echo Browser   host postgres, port 5432 (already registered)
echo This PC   localhost:5432  database w3schools  user w3schools  password w3schools
echo.
echo The database loads from init\01_w3schools.sql the first time its volume is created.
echo Original MySQL dump: archive\w3schools.sql
echo.
echo Try:
echo   \dt
echo   SELECT ProductName, Price FROM Products;
exit /b 0

:up
docker compose up -d
exit /b %ERRORLEVEL%

:psql
docker compose exec -it postgres psql -U w3schools -d w3schools -P pager=off
exit /b %ERRORLEVEL%

:down
docker compose down
exit /b %ERRORLEVEL%

:logs
docker compose logs -f --tail=100
exit /b %ERRORLEVEL%

:reset
docker compose stop postgres
docker compose rm -f postgres
docker volume rm w3schools_postgres_data
docker compose up -d
exit /b %ERRORLEVEL%

:resetall
docker compose down -v
docker compose up -d
exit /b %ERRORLEVEL%
