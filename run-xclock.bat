@echo off
REM 

echo Запуск xclock в Docker контейнере...

REM 
REM 
if "%DISPLAY%"=="" (
    set DISPLAY=host.docker.internal:0
    echo DISPLAY установлен в host.docker.internal:0
)

REM 
docker-compose up xclock

pause

