# STATUS

Оновлено: 2026-11-19 (етап 4 завершено: AI-оцінка в живому `jm-processor`)

## Етапи
| Етап | Стан |
| --- | --- |
| 0. Підготовка (вручну) | ✅ готово: Make API/MCP, бот, OpenAI, connections перевірені; «hello» надіслано через Bot API |
| 1. Каркас і конфіги | ✅ готово: конфіги, 5 тестових payload-ів, Data Store `jobs_seen`, Sheet із заголовками |
| 2. Обробник без AI | ✅ готово: `jm-processor` (dedup → фільтр слів → Jobs log → Telegram); 5 payload → 2 повідомлення, повтор → 0 |
| 3. Збирачі RSS | ✅ закрито 2026-11-19 за тестовими даними (з дозволу користувача): 3 DOU + 3 Djinni у Jobs log, 4 pass / 2 skip, 3 Telegram (+1 втрачене, ECONNRESET → виправлено Break), 0 дублів за url і title+company, 0 Incomplete executions. ⚠️ Добову перевірку на живих даних ще треба провести (див. «Відкриті питання») |
| 4. AI-оцінка і маршрутизація | ✅ готово 2026-11-19: калібрування 16/20 (промпт v2), зміни в живому `jm-processor`; тест 4 payload-ів: instant / digest / skip після AI / fail фільтра — усі SUCCESS |
| 5–8 | не розпочато |

## Make
- Зона: eu1.make.com
- Організація: 7767488 (My Organization); команда: 1769441 (My Team)
- Папка сценаріїв: 419455 `Job_Monitor` (env `MAKE_FOLDER`); містить `jm-processor` (етап 2), `jm-collector-rss-dou`, `jm-collector-rss-djinni` (етап 3). Тимчасові `jm-tmp-*` сценарії/webhook видалено (етап 3: `jm-tmp-sink` 8681810 / hook 4141011; етап 4: `jm-tmp-processor-ai` 8684245 / hook 4141783)
- Ліміти тарифу (операції/міс, мін. інтервал): TODO

## Ресурси
| Ресурс | ID / URL |
| --- | --- |
| Data Store `jobs_seen` | id 265504 (data structure `jm-jobs_seen` id 712006: source text, first_seen date, score number; `key` = ключ запису, 1 MB) |
| Google Sheet `Jobs log` | `1feK3bH0S56xgcQjAKsrspi4xqPRummW4YECZSor3klE` (файл і аркуш `Jobs log`, заголовки A1:M1 за моделлю даних) |
| `jm-processor` | сценарій id 8681156 (**активний** з 2026-11-19, instant webhook, sequential); webhook `jm-processor` id 4140751, URL у `.env` → `JM_PROCESSOR_WEBHOOK_URL` (`https://hook.eu1.make.com/tdma0ia08wamu9zkb008hlk7y8oex2xr`); blueprint `blueprints/processor.json` |
| `jm-collector-rss-dou` | сценарій id 8681862 (**активний** з 2026-11-19); Watch RSS (maxResults 10) → Set variables → HTTP POST на `jm-processor`; розклад: щогодини, 08:00–21:00 Europe/Kyiv, щодня; blueprint `blueprints/collector-rss-dou.json` |
| `jm-collector-rss-djinni` | сценарій id 8681885 (**активний** з 2026-11-19); Watch RSS (maxResults 10) → HTTP GET сторінки → Parse JSON (JSON-LD) → Set variables → HTTP POST; той самий розклад; blueprint `blueprints/collector-rss-djinni.json` |
| Data structure `jm-vacancy` | id 712112 — тіло POST збирачів (8 полів моделі «Нормалізована вакансія») |
| Data structure `jm-ai-score` | id 712351 — Parse JSON відповіді AI (схема `jm_job_score` з `prompts/scoring.md`) |
| `jm-digest` | TODO |
| `jm-telegram-callback` | TODO |

## Connections у Make
- Telegram Bot: `JM Telegram (JobMonitorAlex_bot)` id 13211151 ✅ verified
- Google Sheets: `My Google Docs` id 7810112 (rabotasw акаунт, spreadsheets+drive) ✅ verified
- AI-провайдер: `JM OpenAI` id 13211168 ✅ verified

## Нотатки етапу 2
- Слова фільтра вбудовані у формули модулів 3 (`config/filters.json` → regex). Змінили filters.json → оновити модуль 3 вручну.
- Make IML: regex передавати рядком у лапках (`"/.../g"`), без lookahead і `(?:)` — інакше сценарій не ініціалізується / не матчить; пробіли навколо `{{}}` обрізаються.
- Дублі в Jobs log не пишуться; відфільтровані пишуться з `prefilter=fail: <причина>`, `route=skip`.
- У `blueprints/processor.json` chatId замінено на `__TELEGRAM_CHAT_ID__`.

## Нотатки етапу 3
- Make дозволяє один тригер на сценарій → два сценарії; RSS-тригер сам пам'ятає останній item (нічна пауза нічого не губить). Простій ≈ 1 оп/запуск/сценарій; на вакансію: DOU ~2 оп, Djinni ~4 оп.
- Захист від флуду: точка старту тригерів «From now on» (виставлено 2026-11-19 ~16:15) + фільтр `dateCreated > 2026-11-19T16:15:00+02:00` + `maxResults` 10. Без явної точки старту RSS-тригер теж поводиться як «з цього моменту». Точку старту задати через API не можна — лише в UI (ПКМ на тригері → Choose where to start).
- Тест через API (`scenarios_run`) вимагає активного сценарію → тестові запуски робилися кнопкою Run once в UI.
- Make IML: regex з `\/` або з прапором `i` для HTML-тегів мовчки не матчить → теги замінюються простими рядковими `replace` на маркер `¶`, далі `stripHTML` і `¶` → `newline` (`stripHTML` сам переноси не зберігає). Без цього `QA</li><li>Next` злипається в `QANext` і фільтр слів промахується.
- `salary`: порожній рядок замість `null` (data structure не передає null); `jm-processor` порожнє вже обробляє.
- Не перевірено на живих даних: формат salary і список міст для Djinni (у тестових items їх не було); логіка — за реальною структурою JSON-LD.
- Djinni-сторінки: GET з User-Agent `job-monitor/1.0`, лише для нових items (≤ 10 за запуск), `stopOnHttpError=false` — при помилці company буде порожня.
- У blueprint-ах збирачів URL webhook замінено на `__JM_PROCESSOR_WEBHOOK_URL__` (у Make вписано реальний).
- Знахідка для `jm-processor`: Telegram-модуль має обробник помилок, що ігнорує їх; 1 з 4 повідомлень втрачено через `ECONNRESET` (рядок у Sheet є, `telegram_message_id` порожній). Виправлено 2026-11-19 (з дозволу): обробник Telegram у `jm-processor` → `Break` (5 повторів / 2 хв), увімкнено зберігання незавершених виконань (`dlq`). Через sequential: якщо всі повтори не вдалися, черга webhook чекає ручного розбору в Incomplete executions (дані не губляться).

## Нотатки етапу 4
- Модель: `gpt-6-luna` (connection `JM OpenAI`), модуль `openai-gpt-3:createModelResponse`, json_schema strict, reasoning low, max output 3000, store false. CV вбудовано в instructions (варіант A) — працює кешування промпту. Промпт: `prompts/scoring.md` v2.
- Потік `jm-processor`: 1–8 без змін (dedup, фільтр слів, `jobs_seen`) → Router: **pass** → AI → ai_text → Parse JSON → route (≥75 instant, 50–74 digest, <50 skip) → Jobs log (score, summary, route) → `jobs_seen` score (AddRecord overwrite) → Telegram лише instant → telegram_message_id; **fail** → Jobs log (route=skip), без AI.
- Помилка AI / невалідний JSON → обробник Resume → route=digest, summary `ai_error: no response` / `ai_error: invalid JSON`, score порожній (перевірено на тимчасовій копії, у живому — не відтворювали).
- Калібрування: `docs/stages/stage-4-calibration.md` — v1 11/20, v2 16/20. Розбіжності v2: c04 (junior за текстом — свідомо блокер), c10, c13, c16.
- Вартість: ~2300 токенів вхід (майже все з кешу), ~240 вихід → ≈ $0.0003–0.0005 на вакансію, < $0.01/добу при 10–20 оцінках. Операції: pass-вакансія 14 (16 з Telegram), fail — 9.
- Шаблон Telegram: оцінка, назва, компанія, ЗП, локація, англійська, збіги, прогалини, red flags (якщо є), summary, посилання.
- Порогів `thresholds` (75/50) не змінювали; `min_salary_usd` у промпті більше не знижує score (рішення користувача на калібруванні).
- У `blueprints/processor.json` CV → `__CV__` (підставити `cv/cv.md`), chatId → `__TELEGRAM_CHAT_ID__`. Змінили `prompts/scoring.md` або `cv/cv.md` → оновити instructions модуля 21.
- Тестові рядки в Jobs log з префіксом `[TEST4]` (url `example.com/jm-test/...`) — можна видалити вручну; 1 тестове повідомлення в Telegram.
- Нотатка Make: при sequential=true webhook відповідає «Accepted» одразу, а модуль Webhook response дає WARNING — для синхронних тестів sequential вимикати.

## Відкриті питання
- 2026-11-20 після 21:00: відкладена перевірка етапу 3 на живих даних (Jobs log: рядки з обох джерел від запусків за розкладом, 0 дублів, 0 Incomplete executions). Етап 3 закрито заздалегідь за тестовими даними.
- Одноразово дозавантажити 125 вакансій, відкритих до старту, після етапу 4 (AI-оцінка)?
