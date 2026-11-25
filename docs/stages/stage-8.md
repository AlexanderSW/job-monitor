# Етап 8 (опційно). Cover letter з кнопки

- [ ] Кнопка «Cover letter» → AI-модуль з вашим готовим промптом супровідного листа → текст у відповідь у Telegram

**Готово, коли:** лист під конкретну вакансію приходить протягом хвилини після натискання.

## Контекст
- Правила: `CLAUDE.md`. Стан і ID ресурсів: `docs/STATUS.md`.
- Модель даних і архітектура: `docs/PLAN.md` (розділи «Архітектура», «Модель даних»).

## Що вже відомо (2026-11-25)
- Бот має один webhook — `jm-telegram-callback` (id 8687835). Він приймає `callback_data` `jm:*` від власника: зараз `jm:a` (applied) і `jm:s` (skipped), рядок у Jobs log шукає за `telegram_message_id` (колонка M). Нова кнопка теж піде через цей сценарій: потрібна окрема гілка, яка **не** змінює status.
- Кнопки ставить `jm-processor`, модуль 41 (Telegram instant, `replyMarkup`). Дайджест (`jm-digest`) групує по 8 вакансій в одному повідомленні, тому кнопок на кожну вакансію там немає.
- У Jobs log немає опису вакансії (колонки A–M: date … telegram_message_id). Для листа є: title, company, url, salary, location, summary, а ще текст самого повідомлення (збіги, прогалини). Повний опис DOU/Djinni можна отримати за url; LinkedIn — ні (без запитів на linkedin.com).
- Готовий промпт супровідного листа є в Claude skills користувача: `qa-short-cover-letter` (≤ 900 символів) і `cover-letter-theory` (структура, без кліше) — `~/.claude/skills/synced/…/{qa-short-cover-letter,cover-letter-theory}/SKILL.md`. Перенести у `prompts/cover-letter.md` (джерело правди, як `prompts/scoring.md`).
- AI: connection `JM OpenAI` (id 13211168), модель як у `jm-processor` (`gpt-6-luna`). CV — `cv/cv.md`.
- Операції на межі: Core 10 000/міс на всю організацію (DOU + Djinni + LinkedIn ≈ 360–400 оп./день). Кожен лист — кілька операцій + токени; оцінити.
- Зміни `jm-processor` і `jm-telegram-callback` — це сценарії попередніх етапів: лише з дозволу, з backup у `blueprints/backup/`.
