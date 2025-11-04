# Инструкция по запуску проекта AI-Hacker

## Быстрый старт

### Windows

1. Запустите файл `run_simulator.bat` двойным кликом
2. Скрипт автоматически:
   - Создаст виртуальное окружение (если его нет)
   - Установит все зависимости
   - Предложит выбрать режим работы

3. Выберите режим:
   - **1** - CLI (командная строка)
   - **2** - Web Dashboard (веб-интерфейс)
   - **3** - Демо-сценарий (рекомендуется для первого запуска)

### Linux/Mac

1. Откройте терминал в папке проекта
2. Выполните:
   ```bash
   chmod +x run_simulator.sh demo_run.sh
   ./run_simulator.sh
   ```
3. Выберите режим работы

## Ручная установка

Если автоматические скрипты не работают:

```bash
# 1. Создание виртуального окружения
python -m venv venv

# 2. Активация (Windows)
venv\Scripts\activate

# Активация (Linux/Mac)
source venv/bin/activate

# 3. Установка зависимостей
pip install -r requirements.txt

# 4. Запуск CLI
python -m code.cli

# Или запуск веб-интерфейса
python -m code.dashboard
```

## Демо-сценарий

Для быстрого знакомства с проектом запустите демо:

**Windows:**
```cmd
demo_run.bat
```

**Linux/Mac:**
```bash
./demo_run.sh
```

Демо автоматически выполнит:
- Сканирование портов на localhost
- Выбор цели с помощью AI
- Симуляцию brute-force атаки
- Создание HTML и JSON отчётов

## Примеры команд CLI

```bash
# Сканирование портов
python -m code.cli scan --ip 127.0.0.1 --ports 22,80,443

# Симуляция brute-force
python -m code.cli simulate --target 127.0.0.1 --scenario bruteforce

# Полный сценарий
python -m code.cli simulate --target 127.0.0.1 --scenario full --ports 22,80,443

# Выбор целей AI
python -m code.cli select --scan-first --targets 127.0.0.1 --ports 22,80,443 --count 1

# Просмотр логов
python -m code.cli logs --last 50

# Экспорт отчёта
python -m code.cli export --format html --out reports/report.html
```

## Веб-интерфейс

Запустите:
```bash
python -m code.dashboard
```

Откройте браузер: http://127.0.0.1:5000

## Запуск тестов

```bash
python -m pytest code/tests/
# Или
python -m unittest code.tests.test_all
```

## Структура проекта

```
.
├── code/                    # Исходный код
│   ├── db.py               # База данных
│   ├── utils.py            # Утилиты
│   ├── scanner.py          # Сканирование портов
│   ├── bruteforce.py       # Симуляция brute-force
│   ├── ai_selector.py      # AI-селектор
│   ├── ingest.py           # Контроллер
│   ├── cli.py              # CLI
│   ├── dashboard.py        # Веб-интерфейс
│   ├── export_report.py    # Экспорт отчётов
│   └── tests/              # Тесты
├── db/                     # База данных SQLite
├── docs/                   # Документация
├── reports/                # Экспортированные отчёты
├── requirements.txt        # Зависимости
├── run_simulator.bat       # Скрипт запуска (Windows)
├── run_simulator.sh        # Скрипт запуска (Linux/Mac)
├── demo_run.bat           # Демо (Windows)
└── demo_run.sh            # Демо (Linux/Mac)
```

## Требования

- Python 3.8 или выше
- Все зависимости из requirements.txt

## Важные замечания

⚠️ **Безопасность:**
- Проект блокирует публичные IP-адреса по умолчанию
- Разрешены только localhost и приватные сети (192.168.x.x, 10.x.x.x, 172.16-31.x.x)
- Модуль bruteforce НЕ выполняет реальные атаки, только симуляцию

## Решение проблем

**Проблема:** "Модуль не найден"
- Решение: Убедитесь, что виртуальное окружение активировано

**Проблема:** "IP небезопасен"
- Решение: Используйте localhost (127.0.0.1) или приватные IP

**Проблема:** "Порт 5000 занят"
- Решение: Измените порт в code/dashboard.py или остановите другое приложение

## Дополнительная информация

Подробная документация:
- `README.md` - Общее описание проекта
- `docs/Technical_Specification.md` - Техническая спецификация
- `docs/User_Guide.md` - Руководство пользователя

---

**Удачного использования!**

