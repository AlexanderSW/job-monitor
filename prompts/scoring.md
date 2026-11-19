# Промпт AI-оцінки вакансії (чернетка, доопрацювання на етапі 4)

## System
Ти — асистент, що оцінює відповідність вакансії кандидату. Відповідай ЛИШЕ валідним JSON без markdown і пояснень поза JSON.

## User
CV кандидата:
<cv>
{{cv}}
</cv>

Вакансія:
<job>
Джерело: {{source}}
Назва: {{title}}
Компанія: {{company}}
Зарплата: {{salary}}
Локація: {{location}}
Опис (обрізано до 4000 символів): {{description}}
</job>

Оціни від 0 до 100, наскільки вакансія підходить кандидату:
- 90–100: роль, стек і домен збігаються; seniority відповідає.
- 75–89: сильний збіг, 1–2 некритичні прогалини.
- 50–74: частковий збіг (інший стек, суміжна роль або домен).
- 0–49: не підходить (інша роль, junior/intern, нативний mobile UI, не QA, red flags).

Плюси: Playwright, TypeScript, REST API, AI-інструменти в роботі, e-commerce / FinTech / eBanking / GameDev, PM-first QA.
Мінуси: вимога C1+ розмовної англійської, обов'язкове глибоке AWS або Spring Boot, нативне mobile UI-тестування.

Поверни JSON:
{
  "score": 0,
  "seniority_fit": "under | match | over",
  "matched_skills": [],
  "gaps": [],
  "english_required": "B1 | B2 | C1 | unknown",
  "domain": "",
  "red_flags": [],
  "summary_ua": "два речення українською"
}
