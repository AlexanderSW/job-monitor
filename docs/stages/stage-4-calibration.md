# Етап 4. Калібрування AI-оцінки

20 реальних вакансій (усі проходять фільтр слів). Payload-и: `tests/payloads/calibration/cNN.json`.

Маршрути: **instant** — одразу в Telegram (score ≥ 75), **digest** — у вечірній дайджест (50–74), **log** — лише лог (< 50).
Факти витягнуті з опису автоматично — для точності відкривай посилання.

## Ручна оцінка

| # | Вакансія | Компанія | ЗП | Локація | Ключові факти | Твій маршрут (instant / digest / log) | Причина |
| --- | --- | --- | --- | --- | --- | --- | --- |
| c01 | [QA Engineer](https://jobs.dou.ua/companies/playtech/vacancies/380502/) | Playtech | — | Київ | 1+ р., TS/Java, Postman, Jenkins; англ. intermediate–advanced; офіс Київ | digest | mobile testing обов'язковий, мало досвіду |
| c02 | [Senior Automation QA](https://djinni.co/jobs/785892-senior-automation-qa/) | PsPark | — | віддалено | 3 р., Playwright/JS, Cypress, Postman, REST, Docker, CI/CD | instant | усе підходить: Playwright, API, senior, англ. невисока |
| c03 | [Python QA Automation / SDET (Quantum computers)](https://djinni.co/jobs/854585-python-qa-automation-sdet-quantum-computers/) | V4Scale | — | віддалено | 5+ р., Python/Pytest, Linux; англ. B2–advanced; квантові комп'ютери | log | Python — не моя мова |
| c04 | [QA Engineer](https://djinni.co/jobs/855686-qa-engineer/) | Stormotion | — | віддалено | 2 р., mobile (iOS/Android), англ. intermediate; згадка офісу | digest | більш мануальна, згадка mobile; не в пріоритеті |
| c05 | [Senior Automation QA Engineer (AI-Focused)](https://djinni.co/jobs/858999-senior-automation-qa-engineer-ai-focused/) | Univisia | — | віддалено | 5+ р., REST, SQL, Docker, AWS/Azure, CI/CD, AI-фокус; англ. B2 | digest | класна, але висока англійська (міжнародна команда) |
| c06 | [Senior AQA Engineer – UI Automation (Playwright)](https://djinni.co/jobs/858948-senior-aqa-engineer-ui-automation-playwright/) | Commit Offshore | — | віддалено | 5+ р., Playwright + Python, REST, SQL, Docker, Jenkins, AI | digest | Python основна мова, висока англ., локація Європа |
| c07 | [Senior AQA (Playwright, TypeScript)](https://djinni.co/jobs/857422-senior-aqa-playwright-typescript/) | A-LISTWARE | $2500–2700 | віддалено | 7+ р., Playwright/TS, k6, AWS, GitHub Actions, AI; англ. upper-int. | digest | англійська зависока, локація EU |
| c08 | [Middle+ QA Automation Engineer (Playwright, API + UI)](https://djinni.co/jobs/858014-middle-qa-automation-engineer-playwright-api-/) | Logikaschool | $1000–1200 | віддалено | 3 р., Playwright/TS, API+UI, Postman, SQL, Docker; ЗП $1000–1200 | instant | ЗП занизька, але краще показати одразу |
| c09 | [Middle QA Automation Engineer — FinTech](https://jobs.dou.ua/companies/nerdysoft/vacancies/380279/) | NerdySoft | — | віддалено | 3+ р., Playwright/TS (+Java/Python), REST, SQL, k6/JMeter, AWS; FinTech; англ. B2 | digest | англійська зависока |
| c10 | [QA Engineer (Automation+Manual)](https://djinni.co/jobs/854007-qa-engineer-automation-manual/) | Global Teams Company | — | — | 3+ р. (і «15+»), Playwright/TS, Java, Python, Selenium, Postman; англ. advanced; локація не вказана | digest | англійська, локація |
| c11 | [Automation QA Lead](https://djinni.co/jobs/858493-automation-qa-lead/) | Trinetix | — | віддалено | Lead; Java/Python, CI/CD, AI; деталі в описі | digest | англійська |
| c12 | [Manual QA Engineer (with Payments/Fintech Experience)](https://djinni.co/jobs/858847-manual-qa-engineer-with-payments-fintech-expe/) | GR8_TECH | — | віддалено | 3+ р., manual; REST, SQL, Docker/K8s; платежі/FinTech (iGaming-холдинг); англ. upper-int. | digest/log | англійська, локація |
| c13 | [Manual QA Engineer](https://jobs.dou.ua/companies/4bill-io/vacancies/380440/) | 4bill | $2000–2500 | віддалено | manual, 1–3 р., Postman, REST, SQL; платежі; англ. B1; ЗП $2000–2500 | instant | мануальна, але цікава |
| c14 | [QA Automation (Python)](https://djinni.co/jobs/849528-qa-automation-python/) | King Group | — | Київ | 1+ р., Python/Pytest, Playwright, Selenium, Appium, JMeter; Київ | log | Python, mobile testing |
| c15 | [QA Lead / QA Consultant](https://djinni.co/jobs/859012-qa-lead-qa-consultant/) | Dinarys | — | віддалено | Lead/консультант, 5+ р., Python/Selenium; англ. fluent | log | Python, C1 english |
| c16 | [Senior Test Engineer (SDET)](https://jobs.dou.ua/companies/moonagency/vacancies/373261/) | MoonAgency | $6000–7000 | за кордоном, віддалено | SDET, Playwright/TS, Java, Docker/K8s, CI/CD, AI; англ. upper-int.; ЗП $6000–7000 | digest | англійська, Java давно; варто глянути |
| c17 | [Mobile QA Engineer (IOS&Android)](https://djinni.co/jobs/858514-mobile-qa-engineer-ios-android/) | White Test Lab | — | віддалено | mobile iOS/Android, REST; англ. B2 | log | mobile testing, english |
| c18 | [Manual QA Engineer (Moldova Office Only)](https://jobs.dou.ua/companies/newgmedia/vacancies/380420/) | NewGMedia | — | Кишинів (Молдова) | manual, 2+ р.; лише офіс у Кишиневі | log | локація |
| c19 | [Mobile QA Engineer](https://jobs.dou.ua/companies/devico/vacancies/380375/) | Devico | $1200–1700 | віддалено | mobile, 3 р., Postman, SQL; англ. B1; ЗП $1200–1700 | log | лише mobile testing |
| c20 | [Middle Automation/Manual QA Engineer in Rzeszów](https://djinni.co/jobs/858898-middle-automation-manual-qa-engineer-in-rzesz/) | TalentsToday | — | — | 3+ р., auto+manual, Java/Playwright/Cypress; on-site Ряшів (Польща) | log | локація, рівень англійської |

## Порівняння з AI

| # | Ти | AI v1 | AI v2 | v2 збіг |
| --- | --- | --- | --- | --- |
| c01 | digest | instant 78 | digest 65 | ✅ |
| c02 | instant | instant 94 | instant 94 | ✅ |
| c03 | log | log 35 | log 30 | ✅ |
| c04 | digest | log 35 | log 25 | ❌ junior (до 2 р.) — блокер |
| c05 | digest | instant 95 | digest 70 | ✅ |
| c06 | digest | digest 68 | digest 65 | ✅ |
| c07 | digest | instant 96 | digest 70 | ✅ |
| c08 | instant | log 40 | instant 96 | ✅ |
| c09 | digest | instant 91 | digest 72 | ✅ |
| c10 | digest | digest 68 | log 45 | ❌ fluent англ. + data pipelines = 2 прогалини |
| c11 | digest | instant 78 | digest 65 | ✅ |
| c12 | digest/log | log 48 | digest 70 | ✅ |
| c13 | instant | digest 72 | digest 68 | ❌ AI рахує нюанси FinTech-досвіду |
| c14 | log | log 45 | log 40 | ✅ |
| c15 | log | digest 60 | log 45 | ✅ |
| c16 | digest | digest 62 | log 35 | ❌ Spring Boot + закордон + англ. |
| c17 | log | log 40 | log 25 | ✅ |
| c18 | log | log 35 | log 30 | ✅ |
| c19 | log | log 40 | log 30 | ✅ |
| c20 | log | log 40 | log 35 | ✅ |

**v1: 11/20. v2: 16/20** (ціль ≥ 16). Зміни v2 — див. «Історія версій» у `prompts/scoring.md`.

