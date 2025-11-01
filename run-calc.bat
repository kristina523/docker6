@echo off
REM 
echo Запуск calc.jar в Docker контейнере...
REM 
if not exist "calc.jar" (
    echo ОШИБКА: Файл calc.jar не найден!
    echo Пожалуйста, поместите файл calc.jar в корневую директорию проекта.
    pause
    exit /b 1
)
REM 
REM 
if "%DISPLAY%"=="" (
    set DISPLAY=host.docker.internal:0
    echo DISPLAY установлен в host.docker.internal:0
)
REM 
docker-compose up calc
pause

