#!/bin/bash
# Скрипт запуска AI-Hacker для Linux/Mac
# Создаёт виртуальное окружение, устанавливает зависимости и запускает CLI

echo "============================================"
echo "AI-Hacker - Симулятор атак для обучения"
echo "============================================"
echo ""

# Проверяем наличие Python
if ! command -v python3 &> /dev/null; then
    echo "ОШИБКА: Python 3 не найден. Установите Python 3.8 или выше."
    exit 1
fi

# Создаём виртуальное окружение, если его нет
if [ ! -d "venv" ]; then
    echo "Создание виртуального окружения..."
    python3 -m venv venv
fi

# Активируем виртуальное окружение
echo "Активация виртуального окружения..."
source venv/bin/activate

# Устанавливаем зависимости
echo "Установка зависимостей..."
pip install -q -r requirements.txt

echo ""
echo "============================================"
echo "Выберите режим работы:"
echo "1. CLI (командная строка)"
echo "2. Web Dashboard (веб-интерфейс)"
echo "3. Демо-сценарий"
echo "============================================"
read -p "Ваш выбор (1-3): " choice

case $choice in
    1)
        echo ""
        echo "Запуск CLI..."
        echo "Используйте команды: scan, simulate, select, logs, export"
        echo "Пример: python -m code.cli scan --ip 127.0.0.1 --ports 22,80,443"
        echo ""
        python -m code.cli
        ;;
    2)
        echo ""
        echo "Запуск Web Dashboard..."
        echo "Откройте браузер и перейдите по адресу: http://127.0.0.1:5000"
        echo ""
        python -m code.dashboard
        ;;
    3)
        echo ""
        echo "Запуск демо-сценария..."
        bash demo_run.sh
        ;;
    *)
        echo "Неверный выбор."
        ;;
esac

deactivate

