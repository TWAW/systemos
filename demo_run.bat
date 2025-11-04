@echo off
REM Демо-сценарий для Windows
REM Создаёт тестовое окружение и запускает полный цикл симуляции

echo ============================================
echo Демо-сценарий AI-Hacker
echo ============================================
echo.

REM Активируем виртуальное окружение
if exist "venv\Scripts\activate.bat" (
    call venv\Scripts\activate.bat
) else (
    echo ОШИБКА: Виртуальное окружение не найдено. Запустите run_simulator.bat сначала.
    pause
    exit /b 1
)

echo Шаг 1: Сканирование портов на localhost...
python -m code.cli scan --ip 127.0.0.1 --ports 22,80,443,3389,8080 --async-scan

echo.
echo Шаг 2: Выбор цели с помощью AI...
python -m code.cli select --scan-first --targets 127.0.0.1 --ports 22,80,443,3389 --count 1

echo.
echo Шаг 3: Симуляция brute-force атаки...
python -m code.cli simulate --target 127.0.0.1 --scenario bruteforce --vulnerability 0.3

echo.
echo Шаг 4: Просмотр логов...
python -m code.cli logs --last 10

echo.
echo Шаг 5: Экспорт отчёта...
python -m code.cli export --format html --out reports/demo_report.html
python -m code.cli export --format json --out reports/demo_report.json

echo.
echo ============================================
echo Демо-сценарий завершён!
echo Проверьте файлы отчётов в папке reports/
echo ============================================
pause

