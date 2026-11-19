# STATUS

Оновлено: 2026-11-19 (етап 2 завершено)

## Етапи
| Етап | Стан |
| --- | --- |
| 0. Підготовка (вручну) | ✅ готово: Make API/MCP, бот, OpenAI, connections перевірені; «hello» надіслано через Bot API |
| 1. Каркас і конфіги | ✅ готово: конфіги, 5 тестових payload-ів, Data Store `jobs_seen`, Sheet із заголовками |
| 2. Обробник без AI | ✅ готово: `jm-processor` (dedup → фільтр слів → Jobs log → Telegram); 5 payload → 2 повідомлення, повтор → 0 |
| 3–8 | не розпочато |

## Make
- Зона: eu1.make.com
- Організація: 7767488 (My Organization); команда: 1769441 (My Team)
- Папка сценаріїв: 419455 `Job_Monitor` (env `MAKE_FOLDER`); містить `jm-processor` (етап 2). Тимчасові `jm-tmp-*` сценарії/webhook видалено
- Ліміти тарифу (операції/міс, мін. інтервал): TODO

## Ресурси
| Ресурс | ID / URL |
| --- | --- |
| Data Store `jobs_seen` | id 265504 (data structure `jm-jobs_seen` id 712006: source text, first_seen date, score number; `key` = ключ запису, 1 MB) |
| Google Sheet `Jobs log` | `1feK3bH0S56xgcQjAKsrspi4xqPRummW4YECZSor3klE` (файл і аркуш `Jobs log`, заголовки A1:M1 за моделлю даних) |
| `jm-processor` | сценарій id 8681156 (**неактивний**, instant webhook, sequential); webhook `jm-processor` id 4140751, URL у `.env` → `JM_PROCESSOR_WEBHOOK_URL` (`https://hook.eu1.make.com/tdma0ia08wamu9zkb008hlk7y8oex2xr`); blueprint `blueprints/processor.json` |
| `jm-collector-rss` | TODO |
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

## Відкриті питання
- Вибір моделі OpenAI для оцінки (етап 4).
- Djinni RSS: чи є поле company (етап 3).
