# Етап 6. Додаткові джерела (одна сесія на джерело)

1. LinkedIn: Job Alerts на пошту → `jm-collector-gmail` (Watch emails за ярликом) → розбір листа на окремі вакансії.
2. ~~Work.ua і robota.ua~~ — **пропущено** 2026-11-25 (рішення користувача: не вистачає операцій Make, тариф Core 10 000/міс).
3. Telegram-канали з вакансіями: RSS-міст (наприклад, rss.app) → наявний `jm-collector-rss`. **Відкладено** до після етапу 8.

**Готово, коли:** кожне нове джерело дає вакансії в `Jobs log` у тому ж форматі, без змін в обробнику.

## Контекст
- Правила: `CLAUDE.md`. Стан і ID ресурсів: `docs/STATUS.md`.
- Модель даних і архітектура: `docs/PLAN.md` (розділи «Архітектура», «Модель даних»).

## Сесія 1: LinkedIn через Gmail (2026-11-25) ✅

### Підготовка
- LinkedIn: основна пошта — rabotasw (alerts ідуть лише на основну); Job Alerts «QA Automation · Ukraine» (2 шт., одна з фільтром «Віддалена робота»), щодня, email.
- Gmail: ярлики `jm/linkedin`, `jm/linkedin-error`; фільтр `from:jobalerts-noreply@linkedin.com` → `jm/linkedin`, ніколи не в спам.
- Make: connection `My Gmail connection` (id 7648708) переавторизовано (refresh token був прострочений) + додано scope `gmail.modify` (мітки, «прочитано»).

### Структура листів (без переходу на LinkedIn)
- Alert (`jobalerts-noreply`) і рекомендації (`jobs-noreply`, «X наймає…») мають різний HTML, але однаковий текст (`fullTextBody`): блок вакансії = порожній рядок → назва → компанія → локація → 0–3 службові рядки → `Переглянути вакансію: https://www.linkedin.com/comm/jobs/view/<id>…`; блоки розділені `-----`.
- Alert: 6 вакансій у листі; рекомендації: 2 секції по 2. Зарплата і «Віддалена робота» є лише в HTML рекомендацій — у текст не потрапляють.
- Регулярний вираз (модуль Text parser, JS): `blueprints/collector-gmail.json`, модуль 2. Перевірено на обох типах: 4/4 і 6/6. Make-тригер дає `\r\n` — шаблон допускає `\r*`.

### `jm-collector-gmail`
Watch emails (Gmail filter `label:jm-linkedin from:jobalerts-noreply@linkedin.com is:unread`, mark as read, limit 5) → Text parser (global, «continue when no matches») → Router: є `id` → HTTP POST на `jm-processor` (data structure `jm-vacancy`) / немає → мітка `jm/linkedin-error` + Telegram «у листі не знайдено вакансій» (Break 3×/2 хв).

Операції: 1 на запуск (7/добу), +1 на лист (парсер), +1 на вакансію; лист без вакансій +2. Alert на 6 вакансій = 8 оп. у збирачі + ~9–14 оп. на вакансію в `jm-processor` (дубль ~6).

### Коротший опис і AI (крок 4)
- v2 ставив усім LinkedIn-вакансіям рівно 75 («вакансія розмита») → усі instant. Рішення користувача: промпт v3 — правило 4 «без опису → не вище 70» (→ digest). Перевірка: LinkedIn 60–70 digest, Android 35 skip; калібрування 15/20 (v2 16/20; різниця — c15, яка за повторів дає 44/60/62 — розкид моделі, а не правило).
- Фільтр слів: з коротким описом must-слова шукаються фактично лише в назві → додано `engineer in test`, `automation test`, `test engineer`, `quality engineering` (з дозволу).
- Живий тест: 6 payload-ів alert-листа (`tests/payloads/linkedin/li-05…10`) у `jm-processor`: 3 digest (70/65/60), 2 skip фільтром (hardware, «Software Architect in Test»), 1 дубль з DOU (Intellias, title+company) — не записано. 0 помилок.
- Наскрізний прогін лист → збирач → обробник на живому — з наступним alert-листом (Gmail-тригер запам'ятовує оброблені листи, повторно той самий лист не бере).
