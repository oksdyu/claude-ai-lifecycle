# Anthropic Economic Index: data for claude.ai lifecycle segmentation

Source for every number: [S] [Anthropic Economic Index](https://www.anthropic.com/economic-index), May 2026 period, data updated Jun 24, 2026, CC BY 4.0. Coverage: 121 countries, 50 US states and DC, 22 job categories, 718 occupations with published usage, the top 50 work tasks, 20 request topics, artifact types and collaboration modes per task.

How to read: shares describe conversations matched to tasks or topics. They say nothing about who the users are or what jobs they hold. One period only, so no trends. Usage index = a place's share of Claude usage ÷ its share of working-age population; 1.0 = average. Countries compare with the world, US states with the US.

Where it is used: handbook sections 4, 5, 6, 10 and 11 ([strategy/handbook.md](../strategy/handbook.md)) and the site's market layer page. Full tables: [economic-index-countries-2026-05.csv](economic-index-countries-2026-05.csv), [economic-index-us-states-2026-05.csv](economic-index-us-states-2026-05.csv).

## Worldwide

| Metric | Value |
|---|---|
| Use mix | work 43.4%, personal 40.2%, coursework 16.5% of conversations |
| Collaboration style | 51.4% augmentation: the person stays in the task; 48.6% automation: the person hands the task to Claude |
| Time on a task | tasks a classifier estimates at about 5 hours working alone ran to about 40 minutes with Claude; an order-of-magnitude estimate from conversation content |
| Market concentration | top 10 countries hold 52.8% of observed usage, top 20 hold 65.7% |

## Markets: top 20 countries by share of usage

| Country | Share of usage | Usage index | Work / personal / coursework, % | Augmentation / automation, % |
|---|---|---|---|---|
| United States | 20.16% | 3.87 | 41 / 50 / 9 | 50 / 50 |
| India | 7.12% | 0.3 | 44 / 36 / 20 | 48 / 52 |
| France | 3.95% | 3.97 | 34 / 48 / 18 | 54 / 46 |
| United Kingdom | 3.47% | 3.35 | 39 / 43 / 18 | 55 / 45 |
| Brazil | 3.33% | 0.96 | 57 / 31 / 12 | 49 / 51 |
| Japan | 3.28% | 1.91 | 47 / 47 / 6 | 53 / 47 |
| South Korea | 3.24% | 3.78 | 47 / 38 / 15 | 56 / 44 |
| Germany | 2.98% | 2.4 | 38 / 49 / 14 | 55 / 45 |
| Australia | 2.65% | 6.4 | 43 / 37 / 21 | 55 / 46 |
| Canada | 2.63% | 4.13 | 42 / 50 / 8 | 53 / 47 |
| Indonesia | 2.08% | 0.46 | 29 / 25 / 46 | 52 / 48 |
| Spain | 2.05% | 2.69 | 42 / 39 / 19 | 52 / 48 |
| Italy | 1.5% | 1.7 | 43 / 41 / 16 | 54 / 46 |
| Mexico | 1.32% | 0.63 | 45 / 34 / 21 | 50 / 50 |
| Pakistan | 1.08% | 0.31 | 40 / 30 / 30 | 49 / 51 |
| Netherlands | 1.07% | 3.9 | 41 / 45 / 15 | 55 / 45 |
| Argentina | 1.05% | 1.48 | 47 / 34 / 19 | 52 / 48 |
| Colombia | 1.03% | 1.18 | 45 / 25 / 30 | 50 / 50 |
| Turkey | 0.88% | 0.64 | 40 / 43 / 16 | 50 / 50 |
| Thailand | 0.86% | 0.73 | 53 / 37 / 10 | 47 / 53 |

Market types by use mix, countries with 0.5% or more of usage:

| Market type | Countries | What changes in lifecycle |
|---|---|---|
| Personal-heavy | personal share: US 49.7%, Canada 49.6%, Germany 48.7%, France 48.1%, Japan 47.2% | everyday and moment cards first; weekend sends |
| Work-heavy | work share: Brazil 57.4%, UAE 54.6%, Vietnam 53.1%, Thailand 53.1% | work signal earlier, then the Team plan; weekday-morning sends |
| Study-heavy | coursework share: Indonesia 45.9%, Peru 41.9%, Morocco 34.9%, Colombia 30.1%, Pakistan 29.7% | the learning starter skill, /quiz-me; term and exam calendar per market |

Volume and usage per person:

- highest usage index: Australia 6.4, Singapore 5.8, Switzerland 5.0; small populations push the index up
- India is #2 by volume with 7.1% of usage, at an index of 0.3
- Brazil sits at 0.96, the global average; 62 of 121 countries are below 1.0
- volume decides where a test gets its sample; the index shows where usage per person is still low

## US states: top 10 by share of US usage

| State | Share of US usage | Usage index vs US | Work / personal / coursework, % |
|---|---|---|---|
| California | 19.25% | 1.62 | 42 / 48 / 11 |
| New York | 9.08% | 1.55 | 40 / 49 / 10 |
| Texas | 8.91% | 0.95 | 43 / 50 / 7 |
| Florida | 7.01% | 1.05 | 48 / 47 / 6 |
| Illinois | 3.79% | 1 | 38 / 51 / 11 |
| Washington | 3.57% | 1.51 | 36 / 54 / 10 |
| Georgia | 3.12% | 0.93 | 43 / 50 / 7 |
| Massachusetts | 3.05% | 1.42 | 39 / 48 / 12 |
| Pennsylvania | 3.01% | 0.8 | 38 / 52 / 10 |
| New Jersey | 2.85% | 1.02 | 42 / 49 / 10 |

- California, New York, Texas, Florida and Illinois hold 48% of US usage
- among the 10 largest states, Florida has the highest work share, 47.9%, and Washington the highest personal share, 54.3%
- coursework: Iowa 14.6% and Rhode Island 13.6%, against Utah 4.9% and Alaska 3.5%; US average 8.9%
- use: send windows and seasonal calendars per state cluster, instead of one US calendar

## Use-case clusters: 20 request topics

| Topic | Share of conversations |
|---|---|
| Content creation and copywriting | 22.7% |
| Education and learning | 13.2% |
| Software development | 11.5% |
| Research and intelligence | 10.9% |
| Hobbies and lifestyle | 9.5% |
| Business process and operations | 4.7% |
| Document processing and extraction | 4.3% |
| Data analysis and business intelligence | 3.8% |
| Knowledge retrieval and enterprise search | 3.6% |
| Existential, relational and emotional support | 3.4% |
| Personal AI assistant | 2.9% |
| DevOps and infrastructure | 2.8% |
| Companionship and general conversation | 1.4% |
| Sales and revenue operations | 1.1% |
| Compliance and regulatory | 1.1% |

- by market: software development 14.8% in Brazil and 16.2% in India against 11.5% globally; hobbies and lifestyle 13.6% in the US against 9.5%; education 21.9% in Indonesia and 19.3% in India against 13.2%
- care rule, handbook section 11: emotional support and companionship sessions get no promotional card, nudge or upsell at the limit

## Job categories: conversations matched to each category's tasks

Computer and mathematical 23.8%; arts, design and media 13.6%; education and library 12.8%; sales 9.1%; office and admin 7.9%; management 5.9%; business and financial operations 5.8%; life, physical and social science 4.5%; architecture and engineering 3.6%; healthcare practitioners 3.3%. The top 3 hold 50.1%, the top 6 73.1%. Sales tasks here are mostly product advice: "recommend products to customers" tasks rank #3 and #8 worldwide.

## Top 10 work tasks worldwide, share of all conversations

| # | Task, in plain words | Share |
|---|---|---|
| 1 | find information in electronic sources | 4.95% |
| 2 | answer reference questions | 3.74% |
| 3 | recommend products and services | 2.25% |
| 4 | software and hardware help | 1.98% |
| 5 | write or change code | 1.47% |
| 6 | reference searches | 1.38% |
| 7 | money questions | 1.37% |
| 8 | recommend products to a person's needs | 1.28% |
| 9 | answer students' questions | 1.15% |
| 10 | edit or standardize someone else's text | 1.06% |

These seed the first task offered per declared job in big bet 1, handbook section 10.

## Collaboration style, per occupation's tasks

| Style | mode_primary | Conversations matched to | Next useful thing to show |
|---|---|---|---|
| Delegator | directive, feedback_loop | software developers' tasks 61% automation; collecting web metrics 68%; placing SEO keywords 64% | features that run without the user: Claude Code, Cowork, scheduled tasks, connectors |
| Collaborator | task_iteration, validation | editors' tasks 66% augmentation; marketing managers' tasks 62%; picking KPIs 78% | features that keep context: projects, memory, styles |
| Learner | learning | tutors' tasks: reviewing class material 49% learning mode; teaching study skills 46% | features that teach: the learning style, Research, /quiz-me |

The modes in the handbook's mode_primary tag are the ones the Economic Index publishes per task, so lifecycle tags use the same labels as Anthropic's own classifiers.

## Artifact types, what conversations produce

Explanation 16.7%, document or report 14.9%, advice 10.7%, analysis or summary 5.6%, email 4.6%, app or website 4.2%, plan or strategy 4.1%. Documents reach 18.7% in Brazil and 22.7% in Indonesia.

## Limits

- one period, no trend series: no "growing" or "falling" claims from this data
- inside one occupation, shares are published per occupation, so CRM or lifecycle tasks can't be ranked
- no income, GDP or job data; nothing here says who the users are
