# STATUS

Оновлено: 2026-11-19 (перевірка етапу 0)

## Етапи
| Етап | Стан |
| --- | --- |
| 0. Підготовка (вручну) | ✅ готово: Make API/MCP, бот, OpenAI, connections перевірені; «hello» надіслано через Bot API |
| 1. Каркас і конфіги | файли репозиторію готові; Data Store і Sheet — не створені |
| 2–8 | не розпочато |

## Make
- Зона: eu1.make.com
- Організація: 7767488 (My Organization); команда: 1769441 (My Team)
- Папка сценаріїв: 419455 `Job_Monitor` (env `MAKE_FOLDER`); станом на 2026-11-19 порожня
- Ліміти тарифу (операції/міс, мін. інтервал): TODO

## Ресурси
| Ресурс | ID / URL |
| --- | --- |
| Data Store `jobs_seen` | TODO |
| Google Sheet `Jobs log` | TODO |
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
- Google Sheet ID у .env є — перевірити доступ через Make connection на етапі 1.
- Djinni RSS: чи є поле company (етап 3).
