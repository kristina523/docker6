@echo off
REM 

echo Запуск xeyes в Docker контейнере...

REM 
REM 
if "%DISPLAY%"=="" (
    set DISPLAY=host.docker.internal:0
    echo DISPLAY установлен в host.docker.internal:0
) else (
    echo Используется DISPLAY=%DISPLAY%
)

REM 
REM 
set DISPLAY=%DISPLAY%
docker-compose up xeyes

pause

