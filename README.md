# AI-Hacker (Training) — Safe Local Network Attack Simulator

## ⚠️ ВАЖНОЕ ПРЕДУПРЕЖДЕНИЕ

**Этот инструмент предназначен только для образовательных целей. Не используйте его против систем, которыми вы не владеете и на которые не имеете явного разрешения. Все сетевые операции по умолчанию ограничены локальными диапазонами.**

---

## Описание проекта

AI-Hacker — это безопасный симулятор сетевых атак для обучения и исследований. Проект демонстрирует автоматизированные методы сканирования портов, выбора целей с помощью эвристических алгоритмов и симуляции brute-force атак в **изолированной локальной среде**.

### Основные возможности

- 🔍 **Сканирование портов** — синхронное и асинхронное сканирование портов на целевых хостах
- 🤖 **AI-селектор целей** — эвристический алгоритм оценки и выбора наиболее привлекательных целей
- 🔐 **Симуляция brute-force** — безопасная симуляция подбора учётных данных (только против локальных симуляторов)
- 📊 **Логирование и отчёты** — сохранение всех операций в SQLite и экспорт в JSON/HTML
- 🖥️ **Веб-интерфейс** — Flask dashboard для удобного управления
- 💻 **CLI** — полнофункциональная командная строка

---

## Быстрый старт

### Windows

1. Запустите `run_simulator.bat`
2. Выберите режим работы (CLI или Web Dashboard)
3. Начните с демо-сценария: выберите опцию 3

### Linux/Mac

1. Выполните:
   ```bash
   chmod +x run_simulator.sh
   ./run_simulator.sh
   ```
2. Выберите режим работы
3. Для демо-сценария: выберите опцию 3

### Ручная установка

```bash
# Создание виртуального окружения
python -m venv venv

# Активация (Windows)
venv\Scripts\activate

# Активация (Linux/Mac)
source venv/bin/activate

# Установка зависимостей
pip install -r requirements.txt
```

---

## Использование CLI

### Сканирование портов

```bash
python -m code.cli scan --ip 127.0.0.1 --ports 22,80,443,3389
python -m code.cli scan --ip 192.168.1.1 --ports 1-1024 --async-scan
```

### Симуляция атаки

```bash
# Симуляция brute-force
python -m code.cli simulate --target 127.0.0.1 --scenario bruteforce

# Полный сценарий (сканирование → выбор AI → brute-force)
python -m code.cli simulate --target 127.0.0.1 --scenario full --ports 22,80,443
```

### Выбор целей с помощью AI

```bash
python -m code.cli select --scan-first --targets 127.0.0.1 --ports 22,80,443 --count 1
```

### Просмотр логов

```bash
python -m code.cli logs --last 50
python -m code.cli logs --type scan
```

### Экспорт отчётов

```bash
python -m code.cli export --format html --out reports/report.html
python -m code.cli export --format json --out reports/report.json
```

---

## Веб-интерфейс

Запустите веб-интерфейс:

```bash
python -m code.dashboard
```

Откройте браузер и перейдите по адресу: `http://127.0.0.1:5000`

---

## Структура проекта

```
.
├── code/                   # Основной код проекта
│   ├── __init__.py
│   ├── db.py              # Работа с базой данных
│   ├── utils.py           # Утилиты (валидация IP, логирование)
│   ├── scanner.py         # Сканирование портов
│   ├── bruteforce.py      # Симуляция brute-force
│   ├── ai_selector.py     # AI-селектор целей
│   ├── ingest.py          # Контроллер сценариев
│   ├── cli.py             # CLI интерфейс
│   ├── dashboard.py       # Flask веб-интерфейс
│   ├── export_report.py   # Экспорт отчётов
│   └── tests/             # Юнит-тесты
│       ├── __init__.py
│       └── test_all.py
├── db/                    # База данных
│   └── schema.sql         # SQL схема
├── docs/                  # Документация
│   ├── Technical_Specification.md
│   └── User_Guide.md
├── reports/               # Экспортированные отчёты
├── requirements.txt       # Python зависимости
├── run_simulator.bat      # Скрипт запуска (Windows)
├── run_simulator.sh       # Скрипт запуска (Linux/Mac)
├── demo_run.bat          # Демо-сценарий (Windows)
├── demo_run.sh           # Демо-сценарий (Linux/Mac)
└── README.md             # Этот файл
```

---

## Безопасность

### Ограничения по умолчанию

Проект блокирует операции с публичными IP-адресами. Разрешены только:

- `127.0.0.0/8` (localhost)
- `10.0.0.0/8` (приватная сеть)
- `172.16.0.0/12` (приватная сеть)
- `192.168.0.0/16` (приватная сеть)

### Симуляция brute-force

Модуль `bruteforce.py` **НЕ выполняет реальные атаки**. Он работает только с локальными симуляторами целей (`SimulatedTarget`), которые не подключаются к реальным службам.

---

## Запуск тестов

```bash
# Запуск всех тестов
python -m pytest code/tests/

# Или с unittest
python -m unittest code.tests.test_all
```

---

## Требования

- Python 3.8 или выше
- Зависимости из `requirements.txt`:
  - flask==3.0.0
  - python-dotenv==1.0.0
  - rich==13.7.0
  - pytest==7.4.3
  - pytest-asyncio==0.21.1

---

## Документация

Подробная документация доступна в папке `docs/`:

- **Technical_Specification.md** — техническая спецификация проекта
- **User_Guide.md** — руководство пользователя

---

## Примеры использования

### Пример 1: Базовое сканирование

```python
from code.scanner import scan_ports_sync
from code.utils import parse_port_range

ports = parse_port_range('22,80,443')
result = scan_ports_sync('127.0.0.1', ports)
print(f"Открытые порты: {result['open_ports']}")
```

### Пример 2: Полный сценарий

```python
from code.ingest import ScenarioRunner

runner = ScenarioRunner()
result = runner.run_full_scenario(
    target_ips=['127.0.0.1'],
    ports=[22, 80, 443, 3389],
    select_count=1,
    vulnerability_level=0.3
)
runner.close()
```

---

## Лицензия

Проект создан для образовательных целей. Используйте ответственно.

---

## Автор

Проект создан для демонстрации методов кибербезопасности в безопасной обучающей среде.

---

## Поддержка

При возникновении проблем:

1. Убедитесь, что Python версии 3.8+
2. Проверьте, что все зависимости установлены
3. Убедитесь, что вы используете безопасные IP-адреса (localhost или приватные сети)

---

**Помните: Этот инструмент предназначен только для обучения и использования в контролируемой среде!**

