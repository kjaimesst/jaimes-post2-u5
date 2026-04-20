@echo off
setlocal enabledelayedexpansion

set ROOT=C:\Users\USER\Documents\Web\Jaimes-post2-u5
set APP_DIR=%ROOT%\catalogo-web
set TOMCAT_HOME=C:\Users\USER\Documents\Apps\apache-tomcat-10.1.54
set WAR_SRC=%APP_DIR%\target\catalogo-web-1.0-SNAPSHOT.war
set WEBAPPS=%TOMCAT_HOME%\webapps

if not exist "%TOMCAT_HOME%\bin\startup.bat" (
    echo ERROR: No se encontro Tomcat en %TOMCAT_HOME%
    exit /b 1
)

echo Compilando aplicacion...
cd /d "%APP_DIR%"
call mvn clean package -DskipTests
if errorlevel 1 (
    echo ERROR: Fallo el build Maven.
    exit /b 1
)

echo Deteniendo Tomcat si esta en ejecucion...
cd /d "%TOMCAT_HOME%\bin"
call shutdown.bat >nul 2>&1

echo Limpiando despliegue anterior...
if exist "%WEBAPPS%\catalogo.war" del /f /q "%WEBAPPS%\catalogo.war"
if exist "%WEBAPPS%\catalogo" rmdir /s /q "%WEBAPPS%\catalogo"
if exist "%WEBAPPS%\catalogo-web-1.0-SNAPSHOT.war" del /f /q "%WEBAPPS%\catalogo-web-1.0-SNAPSHOT.war"
if exist "%WEBAPPS%\catalogo-web-1.0-SNAPSHOT" rmdir /s /q "%WEBAPPS%\catalogo-web-1.0-SNAPSHOT"

if not exist "%WAR_SRC%" (
    echo ERROR: WAR no encontrado en %WAR_SRC%
    exit /b 1
)

echo Copiando WAR a Tomcat...
copy /y "%WAR_SRC%" "%WEBAPPS%\catalogo.war" >nul

echo Iniciando Tomcat en http://localhost:8080/catalogo
cd /d "%TOMCAT_HOME%\bin"
call startup.bat

echo Listo. Si no abre inmediatamente, espera 5-10 segundos y recarga.
