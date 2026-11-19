# STATUS

Оновлено: 2026-11-19 (етап 1 завершено)

## Етапи
| Етап | Стан |
| --- | --- |
| 0. Підготовка (вручну) | ✅ готово: Make API/MCP, бот, OpenAI, connections перевірені; «hello» надіслано через Bot API |
| 1. Каркас і конфіги | ✅ готово: конфіги, 5 тестових payload-ів, Data Store `jobs_seen`, Sheet із заголовками |
| 2–8 | не розпочато |

## Make
- Зона: eu1.make.com
- Організація: 7767488 (My Organization); команда: 1769441 (My Team)
- Папка сценаріїв: 419455 `Job_Monitor` (env `MAKE_FOLDER`); станом на 2026-11-19 порожня (етап 1 без сценаріїв, blueprint не експортувався; тимчасовий `jm-tmp-sheet-headers` видалено після запуску)
- Ліміти тарифу (операції/міс, мін. інтервал): TODO

## Ресурси
| Ресурс | ID / URL |
| --- | --- |
| Data Store `jobs_seen` | id 265504 (data structure `jm-jobs_seen` id 712006: source text, first_seen date, score number; `key` = ключ запису, 1 MB) |
| Google Sheet `Jobs log` | `1feK3bH0S56xgcQjAKsrspi4xqPRummW4YECZSor3klE` (файл «Vacancies tracker 2», аркуш «Аркуш1», заголовки A1:M1 за моделлю даних) |
| `jm-processor` (webhook) | TODO |
| `jm-collector-rss` | TODO |
| `jm-digest` | TODO |
| `jm-telegram-callback` | TODO |

## Connections у Make
- Telegram Bot: `JM Telegram (JobMonitorAlex_bot)` id 13211151 ✅ verified
- Google Sheets: `My Google Docs` id 7810112 (rabotasw акаунт, spreadsheets+drive) ✅ verified
- AI-провайдер: `JM OpenAI` id 13211168 ✅ verified

## Відкриті питання
- Вибір моделі OpenAI для оцінки (етап 4).
- Назва файлу Sheet («Vacancies tracker 2») і аркуша («Аркуш1») відрізняються від `Jobs log` — перейменувати за бажанням; сценарії звертаються за ID.
- Djinni RSS: чи є поле company (етап 3).
