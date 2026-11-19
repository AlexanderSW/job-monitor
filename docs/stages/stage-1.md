# Етап 1. Каркас проєкту і конфіги

- [ ] `CLAUDE.md`, `docs/STATUS.md`, `.env.example`
- [ ] `config/filters.json`: must-words, stop-words, досвід, формат, мінімальна зарплата, пороги 75/50
- [ ] `config/sources.json`: RSS-посилання DOU і Djinni з фільтрами
- [ ] Data Store `jobs_seen` і Google Sheet `Jobs log` за моделлю даних
- [ ] 5 тестових вакансій у `tests/payloads/` (2 релевантні, 2 нерелевантні, 1 дубль)

**Готово, коли:** Data Store і таблиця існують, їхні ID записані в `STATUS.md`.

## Контекст
- Правила: `CLAUDE.md`. Стан і ID ресурсів: `docs/STATUS.md`.
- Модель даних і архітектура: `docs/PLAN.md` (розділи «Архітектура», «Модель даних»).
