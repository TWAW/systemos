@echo off
REM Скрипт запуска AI-Hacker для Windows
REM Создаёт виртуальное окружение, устанавливает зависимости и запускает CLI

echo ============================================
echo AI-Hacker - Симулятор атак для обучения
echo ============================================
echo.

REM Проверяем наличие Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ОШИБКА: Python не найден. Установите Python 3.8 или выше.
    pause
    exit /b 1
)

REM Создаём виртуальное окружение, если его нет
if not exist "venv" (
    echo Создание виртуального окружения...
    python -m venv venv
)

REM Активируем виртуальное окружение
echo Активация виртуального окружения...
call venv\Scripts\activate.bat

REM Устанавливаем зависимости
echo Установка зависимостей...
pip install -q -r requirements.txt

echo.
echo ============================================
echo Выберите режим работы:
echo 1. CLI (командная строка)
echo 2. Web Dashboard (веб-интерфейс)
echo 3. Демо-сценарий
echo ============================================
set /p choice="Ваш выбор (1-3): "

if "%choice%"=="1" (
    echo.
    echo Запуск CLI...
    echo Используйте команды: scan, simulate, select, logs, export
    echo Пример: python -m code.cli scan --ip 127.0.0.1 --ports 22,80,443
    echo.
    python -m code.cli
) else if "%choice%"=="2" (
    echo.
    echo Запуск Web Dashboard...
    echo Откройте браузер и перейдите по адресу: http://127.0.0.1:5000
    echo.
    python -m code.dashboard
) else if "%choice%"=="3" (
    echo.
    echo Запуск демо-сценария...
    call demo_run.bat
) else (
    echo Неверный выбор.
)

pause

