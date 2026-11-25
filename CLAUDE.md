# Job Monitor Agent

Агент на Make кожні 30–60 хв перевіряє джерела вакансій (DOU, Djinni, LinkedIn через Gmail; Telegram-канали — відкладено, Work.ua/robota.ua — пропущено).
Кожна нова вакансія проходить дедуплікацію, фільтр слів і AI-оцінку 0–100 відносно `cv/cv.md`.
Релевантні (score ≥ 75) — одразу в Telegram, 50–74 — у вечірній дайджест, усе — у Google Sheet `Jobs log`.

## Поточний етап
Етап 8 — cover letter з кнопки. Етапи 0–5 завершено; етап 6: LinkedIn через Gmail ✅, Work.ua/robota.ua пропущено (бракує операцій Make), Telegram-канали і етап 7 відкладено. Промпт оцінки — v3. Деталі: `docs/stages/stage-N.md`, стан: `docs/STATUS.md`.
Повний план (`docs/PLAN.md`) читати лише за потреби.

## Правила
- Секрети лише в Make Connections і `.env`; у репозиторії — тільки `.env.example`.
- Кожен сценарій має префікс `jm-` (`jm-processor`, `jm-collector-rss-*`, `jm-collector-gmail`, `jm-digest`, `jm-telegram-callback`) і лежить у папці Make `Job_Monitor` (id 419455, team 1769441, eu1).
- Збирачі не містять логіки фільтрації: тільки збір і нормалізація → POST на webhook `jm-processor`.
- Формат нормалізованої вакансії (`docs/PLAN.md` → «Модель даних») змінюємо лише разом з `PLAN.md` і всіма збирачами.
- Сценарій активується за розкладом лише після успішного тестового запуску і підтвердження користувача.
- Не змінювати сценарії попередніх етапів без дозволу.
- Одна сесія = один етап. Спершу план у 5–10 кроків, потім реалізація.
- У кінці етапу: перевірити «Готово, коли», експортувати blueprint у `blueprints/`, оновити `docs/STATUS.md`, commit.
- Без скрапінгу LinkedIn, без обходу захисту сайтів, інтервал опитування не частіше 30 хв.

## Файли
- `config/filters.json` — must/stop-слова, пороги; `config/sources.json` — фіди.
- `prompts/scoring.md` — промпт оцінки; `tests/payloads/` — тестові вакансії; `scripts/send-payloads.sh` — відправка на webhook.
