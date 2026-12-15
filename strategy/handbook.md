# Claude.ai Lifecycle Marketing Strategy, v2

Oksana Diu, Dec 9, 2026

**Table of Contents**

- [Definitions](#definitions)
- [1. Bottom line](#1-bottom-line)
- [2. Thesis: what keeps people](#2-thesis-what-keeps-people)
- [3. Profit formula](#3-profit-formula)
- [4. Numbers used in this plan](#4-numbers-used-in-this-plan)
- [5. Segmentation](#5-segmentation)
- [6. Task-type signals: Clio, policy, and how to make them usable](#6-task-type-signals-clio-policy-and-how-to-make-them-usable)
- [7. Space and channels: what goes where](#7-space-and-channels-what-goes-where)
- [8. Message examples from the claude.ai rewrites (my own inbox, last 2 years)](#8-message-examples-from-the-claudeai-rewrites-my-own-inbox-last-2-years)
- [9. Experiment engine: incrementality and test design](#9-experiment-engine-incrementality-and-test-design)
- [10. Growth experiments](#10-growth-experiments)
- [11. Protection layer](#11-protection-layer)
- [12. 45-day plan: checkpoints](#12-45-day-plan-checkpoints)
- [Sources](#sources)

## Definitions

| Term used here                   | Meaning                                                                                                                                                                                                                            | Measured by                                                                              |
|----------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------|
| **lifecycle marketing**, my CRM  | owned, direct messages to known users: in-product, email, push. Each one moves a person one step: activation, retention, monetization                                                                                              | lift in CR and ARPU vs global holdout; reach: consent %, delivery %, opt-out %; RPR      |
| **monetization**, my CVM         | the decision layer: who gets attention, which offer, at what cost to serve. Value = plan fee + extra usage − compute − fees, plus headroom to the next plan                                                                        | contribution / user / mo; plan moves (up + down) ÷ payers; offer cost per incremental \$ |
| **activation, magic moment**     | first real result on the user's own work, fast                                                                                                                                                                                     | W2 active days / new user; % new users with 2+ use cases by D30                          |
| **retention, tenure**            | months kept for paid, weeks active for all. AEI term for time on Claude: tenure                                                                                                                                                    | D60 and D90 paid retention %; W4 and W8 active %; survival curve / cohort                |
| **usage limits**, my "cap"       | 5-hour and weekly limits, limit resets, extra usage                                                                                                                                                                                | limit hits / user / wk; usage Y days after a hit ÷ Y days before                         |
| **growth experiments, big bets** | tests against a holdout. Big bets change a surface or a model of the user; micro-optimizations tune copy and timing. Amol's split: ~70% big bets[<sup>1</sup>](https://www.lennysnewsletter.com/p/anthropics-1b-to-19b-growth-run) | incremental retention % and ARPU vs control, net of offer cost                           |
| **CASH**                         | Claude Accelerates Sustainable Hypergrowth, the growth automation already running. Lifecycle plugs into it                                                                                                                         | mapped in wk 1: flows, triggers, holdout                                                 |

CR conversion rate; ARPU average revenue per user; RPR revenue per recipient; W2, D30: week 2, day 30 after signup or first payment; wk week; mo month.

## 1. Bottom line

- claude.ai is a flat fee on a variable cost. Lifecycle works on three things at once: free → paid, months kept, and usage that fits the plan
- outside data: Claude's monthly churn fell from 55% in Aug 2025 to 36% in Feb 2026, against 25% for ChatGPT[<sup>2</sup>](https://apptopia.com/en/insights/gen-ai-chatbots-march-2026-apptopia-data-brief-claude-gets-traction/). Churn is falling fast, so the bigger gap is adoption and the nudge, as in the thesis.
- the market is multi-homed: 3.0 assistants per user[<sup>3</sup>](https://www.menlovc.com/perspective/2026-the-state-of-consumer-ai/), loyalty to "AI in general", switching spikes at model launches[<sup>4</sup>](https://fortune.com/2026/12/06/ai-subscription-retention-harvard-study/). So retention comes from being the default for a specific job at a specific moment
- Anthropic already knows the jobs and moments in aggregate, from the Economic Index via Clio-style privacy-preserving classifiers. The gap is turning that into events and tags lifecycle can act on, inside the privacy policy, see section 6
- order: 2 quick tests on flows already running by day 10 → data trusted and holdout confirmed by day 15 → 5 tests live by day 30: 3 big bets, 2 micro; big bets in this order: the welcome window with its email flows, then the limit moment → readouts by day 45 → predictive layer after 2 cycles

## 2. Thesis: what keeps people

| Principle                                      | What it means in lifecycle                                                                                                                                          |
|------------------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **Usefulness**, job to be done                 | people stay for the jobs Claude does for them: code, writing, research, analysis, everyday life                                                                     |
| **Care**, knowing when to stay quiet           | every send spends attention                                                                                                                                         |
| **The next useful thing**, capability overhang | most users touch a small part of Claude: projects, memory, connectors, artifacts, research, Claude Code, Cowork                                                     |
| **Moments**                                    | use has a clock: recipes peak at 6pm, business email at 10–11am, tax 8x on Apr 14[<sup>5</sup>](https://www.anthropic.com/research/economic-index-june-2026-report) |

**The approach in three phases**

<img src="https://claudeai.oksanadiu.com/handbook-img/h2_phases.jpg" width="620" />

| Phase                                        | What lifecycle does at claude.ai                                                                                                                         | Metric                                                       |
|----------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------|--------------------------------------------------------------|
| 1, activation window: onboarding             | [ask the job at sign-up](https://claudeai.oksanadiu.com/#/survey); [one starter skill to type](https://claudeai.oksanadiu.com/#/plan)                    | survey coverage; week-2 active days                          |
| 1, activation window: magic moment           | [first real result on the user's own work, fast](https://claudeai.oksanadiu.com/#/tests)                                                                 | share of new users with a real task in sessions 1 to 3       |
| 2, retention: ongoing use                    | [a weekly habit, more use cases](https://claudeai.oksanadiu.com/#/seg/f-habit); [re-activate users who go quiet](https://claudeai.oksanadiu.com/#/tests) | W4 and W8 active; use cases by day 30; return within 14 days |
| 3, churn prevention: first renewal, drop-off | [predict lapse from usage signals](https://claudeai.oksanadiu.com/#/signals); [act before the first renewal](https://claudeai.oksanadiu.com/#/tests)     | first-renewal rate; 60-day paid retention                    |

**Metric tree: from the financial goal to channel rates**

<img src="https://claudeai.oksanadiu.com/handbook-img/h2_mtree.jpg" width="620" />

Adapted from my CRM metric tree for lifecycle and retention at claude.ai. Scope, coverage, reach and involve run per channel; every box is a placeholder with its formula.

## 3. Profit formula

monthly contribution per user = plan fee × (1 − fees) + extra usage − Σ (usage per model × cost per model) − support and payment costs

| Input                           | Value                                                                           | Status                                                        |
|---------------------------------|---------------------------------------------------------------------------------|---------------------------------------------------------------|
| Plan fee                        | \$0 / \$20 / \$100 / \$200                                                      | public                                                        |
| Fees                            | app stores 15–30%; web payments: D₁ = payment processor fees ÷ web plan revenue | \[B\] Apple / Google published rates                          |
| Extra usage                     | billed at API rates on Pro, Max, Ultra                                          | public; volume: D₂ = extra usage billed in the month ÷ payers |
| Usage per model, cost per model | D₃ = tokens per user per model × cost per token per model, per plan             | placeholder, from finance                                     |
| Months kept                     | D₄ = area under the paid survival curve per cohort; quick version 1 ÷ D₅        | placeholder, from billing                                     |

The \$ size gets filled at CP3 from claude.ai data. v1's \$ figures were built on open data, assumptions or use placeholders.

what follows: monetary value barely varies (fixed plan prices, free users all at \$0), so value = plan + extra usage − cost to serve + headroom to the next plan. A payer at 30% utilization is profitable and at risk; one at 95% is costly and ready to move up.

**Mechanics: what moves each lever**

Each lever is a term of the formula above, or of its lifetime version: monthly contribution × months kept. Lifecycle can move five of them; fees and support costs it cannot. The table links each lever to its term and what moves it; each mechanic links to its page on the site.

| Lever        | Term in the formula                             | Mechanics                                                                                                                                                                                                                                                                            |
|--------------|-------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Share paying | plan fee above \$0: free users who start paying | [free → paid at the limit](https://claudeai.oksanadiu.com/#/tests); activation from [the declared job](https://claudeai.oksanadiu.com/#/survey) and [a starter skill](https://claudeai.oksanadiu.com/#/plan); [Team plan for work signals](https://claudeai.oksanadiu.com/#/signals) |
| Plan revenue | plan fee: which plan, monthly or annual         | [Pro → Max or Ultra at the cap](https://claudeai.oksanadiu.com/#/tests); [monthly → annual switch](https://claudeai.oksanadiu.com/#/tests)                                                                                                                                           |
| Extra usage  | extra usage                                     | [extra usage as one of three choices at the limit wall](https://claudeai.oksanadiu.com/#/tests)                                                                                                                                                                                      |
| Months kept  | months kept: multiplies every monthly term      | [first renewal](https://claudeai.oksanadiu.com/#/tests); [re-activation before renewal](https://claudeai.oksanadiu.com/#/rfm); [monthly → annual switch](https://claudeai.oksanadiu.com/#/tests); failed-payment recovery; [winback](https://claudeai.oksanadiu.com/#/tests)         |
| Compute      | Σ (usage per model × cost per model)            | [right model for the task](https://claudeai.oksanadiu.com/#/tests); a fresh chat with a summary in long threads                                                                                                                                                                      |

**First renewal.** Across AI apps, the gap between strong and weak retention sits mostly at the first renewal, see section 4. So the first paid month gets its own metric: D₆ = payers who renew the first time ÷ payers due a first renewal, per plan and per upgrade trigger.

**Monthly → annual switch.** D₇ = 12 × annual price a month − monthly price × D₄, per switcher. On Pro that is \$17 × 12 = \$204 a year against \$20 a month[<sup>6</sup>](https://claude.com/pricing), so the switch wins on revenue for a payer who would stay under 10.2 months. Kept on the list as a lever; who gets the offer and when, including users who just hit a limit, is still open.

Since I don't have access to actual data, I am replacing it with placeholders and formulas.

## 4. Numbers used in this plan

\[S\] = sourced figure, \[B\] = public benchmark from another product or the category, D = placeholder with its formula. Sources are in the footnotes. "Unverified" = I couldn't check the primary source.

| Metric                                 | Value                                                                                                                                                                                                                                                                                                                                                                  |
|----------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Plans                                  | \[S\] Free \$0, Pro \$20 or \$17/mo annual, Max \$100, Ultra \$200[<sup>6</sup>](https://claude.com/pricing)                                                                                                                                                                                                                                                           |
| claude.ai monthly users                | D₈ = accounts with 1+ chat in the calendar month; no official number. Outside estimates: 134M in Q1 2026 and 245M in Jun 2026, unverified, scopes differ[<sup>7</sup>](https://www.theregister.com/2026/04/30/openai_anthropic_top_lines_research_counterpoint/)[<sup>8</sup>](https://techcrunch.com/2026/06/16/chatgpts-market-share-slips-below-50-for-first-time/) |
| Claude mobile DAU                      | \[S\] 11.3M on Mar 2, 2026, up from ~4M on Jan 1[<sup>9</sup>](https://techcrunch.com/2026/03/06/claudes-consumer-growth-surge-continues-after-pentagon-deal-debacle/)                                                                                                                                                                                                 |
| Share of users paying                  | D₉ = paying accounts ÷ D₈. Outside: 13% per Sensor Tower, scope unclear, unverified; 82% of Claude users in a survey say they pay, self-reported[<sup>8</sup>](https://techcrunch.com/2026/06/16/chatgpts-market-share-slips-below-50-for-first-time/)[<sup>3</sup>](https://www.menlovc.com/perspective/2026-the-state-of-consumer-ai/)                               |
| Paid subscribers                       | \[S\] "more than doubled" in early 2026; US paying consumers +~75% Jan → Jun[<sup>10</sup>](https://techcrunch.com/2026/03/28/anthropics-claude-popularity-with-paying-consumers-is-skyrocketing/)[<sup>11</sup>](https://techcrunch.com/2026/06/25/anthropics-claude-is-winning-over-paid-consumers-a-market-owned-by-chatgpt/)                                       |
| Monthly churn, free + paid             | \[S\] Claude 55% in Aug 2025, 36% in Feb 2026; ChatGPT 25%[<sup>2</sup>](https://apptopia.com/en/insights/gen-ai-chatbots-march-2026-apptopia-data-brief-claude-gets-traction/)                                                                                                                                                                                        |
| Frequency stickiness                   | \[B\] 68% of high-frequency users stay high next month, ~50% of low-frequency users churn, 24–25% of churned come back each month, all assistants[<sup>12</sup>](https://apptopia.com/en/insights/gen-ai-chatbots-may-2026-apptopia-data-brief-daus-fall-but-high-frequency-usage-is-sticky/)                                                                          |
| Dual payers, ChatGPT + Claude          | \[S\] 24.7% kept only Claude, 5.0% kept only ChatGPT[<sup>13</sup>](https://ask.yipitdata.com/insights/chatgpt-claude-dual-subscriber-retention)                                                                                                                                                                                                                       |
| Annual paid retention, all AI labs     | \[B\] 20–45%, +10% price → −46% demand, working paper[<sup>4</sup>](https://fortune.com/2026/12/06/ai-subscription-retention-harvard-study/)                                                                                                                                                                                                                           |
| AI app subscriptions, year-1 retention | \[B\] monthly plans 6.1% average, annual 21.1%[<sup>14</sup>](https://www.revenuecat.com/blog/growth/ai-app-retention-study)                                                                                                                                                                                                                                           |
| Use mix on Claude                      | \[S\] personal 42%, work ~46%, coursework 12% in Feb 2026; personal ~35% weekdays → ~50% weekends[<sup>15</sup>](https://www.anthropic.com/research/economic-index-march-2026-report)[<sup>5</sup>](https://www.anthropic.com/research/economic-index-june-2026-report)                                                                                                |
| Use mix, May 2026                      | \[S\] work 43.4%, personal 40.2%, coursework 16.5% of conversations[<sup>16</sup>](https://www.anthropic.com/economic-index)                                                                                                                                                                                                                                           |
| Tenure effect                          | \[S\] users 6+ months: ~10% fewer personal chats, +7pp work, +3–5pp task success; Anthropic flags survivorship bias[<sup>15</sup>](https://www.anthropic.com/research/economic-index-march-2026-report)                                                                                                                                                                |
| Task success                           | \[S\] personal 78%, software 61%[<sup>17</sup>](https://www.anthropic.com/research/anthropic-economic-index-january-2026-report)                                                                                                                                                                                                                                       |
| Collaboration style                    | \[S\] 51.4% augmentation: the person stays in the task; 48.6% automation: the person hands the task to Claude[<sup>16</sup>](https://www.anthropic.com/economic-index)                                                                                                                                                                                                 |
| Time on a task                         | \[S\] tasks a classifier estimates at about 5 hours working alone ran to about 40 minutes with Claude; an order-of-magnitude estimate from conversation content[<sup>16</sup>](https://www.anthropic.com/economic-index)                                                                                                                                               |
| Usage by market                        | \[S\] top 10 countries hold 52.8% of observed usage; US 20.2%, India 7.1%, France 4.0%, UK 3.5%, Brazil 3.3%[<sup>16</sup>](https://www.anthropic.com/economic-index)                                                                                                                                                                                                  |
| First renewal, AI app subscriptions    | \[B\] on monthly plans, 57.9% of subscribers at high-retention AI apps renew the first time vs 30.2% at low-retention apps; by the third renewal the gap narrows to 79.5% vs 68.5%[<sup>14</sup>](https://www.revenuecat.com/blog/growth/ai-app-retention-study). These are patterns, not proof of causation.                                                          |
| Free → paid per month                  | D₁₀ = free accounts that start a paid plan in the month ÷ free accounts at the start of the month                                                                                                                                                                                                                                                                      |
| Churn by plan                          | D₅ = payers on the plan who cancel or lapse in the month ÷ payers on the plan at the start of the month                                                                                                                                                                                                                                                                |
| Compute cost per user                  | D₁₁ = Σ (tokens per model × cost per token per model) ÷ active users, per plan                                                                                                                                                                                                                                                                                         |
| Consumer margin                        | D₁₂ = (plan revenue + extra usage − compute − app store and payment fees) ÷ (plan revenue + extra usage)                                                                                                                                                                                                                                                               |

D₁₀ to D₁₂ are not public: first ask in week 1. Since I don't have access to actual data, I am replacing it with placeholders and formulas.

## 5. Segmentation

Base: lifecycle stage × utilization, usage ÷ plan limit over the last XX days. Layers on top: use-case cluster, cadence, interaction mode, surface, market. Sizes and baselines are placeholders with their formula until measured; benchmarks shown where one exists.

| Stage | Segment        | Rule, thresholds from natural breaks                   | KPI                                                          | Baseline                                                                                                                                                                                                                                            |
|-------|----------------|--------------------------------------------------------|--------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Free  | New / inactive | signup ≤ T₁ days, \< A₁ active days                    | week-2 active days                                           | D₁₃ = active days in days 8–14 ÷ users who signed up that week                                                                                                                                                                                      |
| Free  | Light          | 1 to A₂ active days / week                             | weekly active rate                                           | D₁₄ = segment users active in the week ÷ segment users; \[B\] low-frequency churn ~50% / month[<sup>12</sup>](https://apptopia.com/en/insights/gen-ai-chatbots-may-2026-apptopia-data-brief-daus-fall-but-high-frequency-usage-is-sticky/)          |
| Free  | Habit          | ≥ A₂ days / week, few limit hits                       | 30-day paid conversion                                       | D₁₅ = segment users who pay within 30 days ÷ segment users; \[B\] high-frequency stay 68%[<sup>12</sup>](https://apptopia.com/en/insights/gen-ai-chatbots-may-2026-apptopia-data-brief-daus-fall-but-high-frequency-usage-is-sticky/)               |
| Free  | At limit       | ≥ L₁ limit hits / week                                 | 14-day paid conversion                                       | D₁₆ = users who pay within 14 days of entering ÷ users who entered                                                                                                                                                                                  |
| Paid  | Underusing     | utilization \< U₁                                      | 60-day retention                                             | D₁₇ = users still paying 60 days after entering ÷ users who entered                                                                                                                                                                                 |
| Paid  | Good fit       | U₁–U₂                                                  | annual adoption                                              | D₁₈ = segment payers on annual billing ÷ segment payers                                                                                                                                                                                             |
| Paid  | At cap         | \> U₂ or ≥ L₂ hits                                     | upgrade or extra-usage rate; usage in the Y days after a hit | D₁₉ = users who upgrade or buy extra usage within Y days of a hit ÷ users with a hit                                                                                                                                                                |
| Paid  | Moved surface  | claude.ai activity down, Claude Code / Cowork / API up | retention per account across surfaces                        | D₂₀ = accounts active on any surface in month 2 ÷ accounts active in month 1                                                                                                                                                                        |
| Team  | Work signal    | company domain, shares, work-context share \> P₁       | Team plans started                                           | D₂₁ = Team plans started in the month ÷ users with a work signal                                                                                                                                                                                    |
| All   | Lapsing        | gap ÷ own median gap \> G₁                             | return within 14 days                                        | D₂₂ = users back within 14 days of entering ÷ users who entered; \[B\] 24–25% of churned return monthly[<sup>12</sup>](https://apptopia.com/en/insights/gen-ai-chatbots-may-2026-apptopia-data-brief-daus-fall-but-high-frequency-usage-is-sticky/) |

Since I don't have access to actual data, I am replacing it with placeholders and formulas.

Segment names match the segmentation cube on the site. Moved surface and Lapsing sit across the cube: a user in any cell can also be in one of them.

"Moved surface": a coder who moves from claude.ai to Claude Code looks like churn in a claude.ai dashboard. Measure per account first.

**Layers from the Anthropic Economic Index, May 2026**

How to read: shares describe conversations matched to tasks or topics. They say nothing about who the users are or what jobs they hold. One period only, so no trends. Usage index = a place's share of Claude usage ÷ its share of working-age population; 1.0 = average. Countries compare with the world, US states with the US[<sup>16</sup>](https://www.anthropic.com/economic-index).

**Market layer, by use mix**

Countries with 0.5% or more of usage. Global mix: work 43.4%, personal 40.2%, coursework 16.5%.

| Market type    | Countries                                                                                                                                                   | What changes in lifecycle                                               |
|----------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------|-------------------------------------------------------------------------|
| Personal-heavy | \[S\] personal share: US 49.7%, Canada 49.6%, Germany 48.7%, France 48.1%, Japan 47.2%[<sup>16</sup>](https://www.anthropic.com/economic-index)             | everyday and moment cards first; weekend sends                          |
| Work-heavy     | \[S\] work share: Brazil 57.4%, UAE 54.6%, Vietnam 53.1%, Thailand 53.1%[<sup>16</sup>](https://www.anthropic.com/economic-index)                           | work signal earlier, then the Team plan; weekday-morning sends          |
| Study-heavy    | \[S\] coursework share: Indonesia 45.9%, Peru 41.9%, Morocco 34.9%, Colombia 30.1%, Pakistan 29.7%[<sup>16</sup>](https://www.anthropic.com/economic-index) | the learning starter skill, /quiz-me; term and exam calendar per market |

**Volume and usage per person[<sup>16</sup>](https://www.anthropic.com/economic-index)**

- \[S\] highest usage index: Australia 6.4, Singapore 5.8, Switzerland 5.0; small populations push the index up
- \[S\] India is \#2 by volume with 7.1% of usage, at an index of 0.3
- \[S\] Brazil sits at 0.96, the global average; 62 of 121 countries are below 1.0
- use: volume decides where a test gets its sample; the index shows where usage per person is still low

**US states[<sup>16</sup>](https://www.anthropic.com/economic-index)**

- \[S\] California, New York, Texas, Florida and Illinois hold 48% of US usage
- \[S\] among the 10 largest states, Florida has the highest work share, 47.9%, and Washington the highest personal share, 54.3%
- \[S\] coursework: Iowa 14.6% and Rhode Island 13.6%, against Utah 4.9% and Alaska 3.5%; US average 8.9%
- use: send windows and seasonal calendars per state cluster, instead of one US calendar

**Use-case clusters: 20 request topics[<sup>16</sup>](https://www.anthropic.com/economic-index)**

- \[S\] the top 5 hold 67.8% of conversations: content creation and copywriting 22.7%, education and learning 13.2%, software development 11.5%, research 10.9%, hobbies and lifestyle 9.5%
- \[S\] by market: software development 14.8% in Brazil and 16.2% in India against 11.5% globally; hobbies and lifestyle 13.6% in the US against 9.5%; education 21.9% in Indonesia and 19.3% in India against 13.2%
- use: seed clusters for use_case_primary, section 6; the survey's 6 jobs are checked against these 5 topics at the first readout, WBS 8.7

**Job categories: 22[<sup>16</sup>](https://www.anthropic.com/economic-index)**

- \[S\] conversations matched to tasks in the top 3 categories hold 50.1%: computer and mathematical 23.8%; arts, design and media 13.6%; education and library 12.8%
- \[S\] the top 6 hold 73.1%, adding sales 9.1%, office and admin 7.9%, management 5.9%
- \[S\] sales tasks here are mostly product advice: "recommend products to customers" tasks rank \#3 and \#8 worldwide, so they read as everyday shopping questions

## 6. Task-type signals: Clio, policy, and how to make them usable

**Is Clio still active?** The privacy center article on Clio was updated Mar 16, 2026[<sup>18</sup>](https://privacy.anthropic.com/en/articles/10812588-how-does-clio-analyze-usage-patterns-while-protecting-user-data), and the AEI June 2026 report[<sup>5</sup>](https://www.anthropic.com/research/economic-index-june-2026-report) classifies conversations with privacy-preserving classifiers: "transcripts are only read by another instance of Claude".

**What Clio can't do for lifecycle:** the research version works on "broad, aggregate patterns only, never analyzing any specific individual or customer's behavior"[<sup>18</sup>](https://privacy.anthropic.com/en/articles/10812588-how-does-clio-analyze-usage-patterns-while-protecting-user-data), with minimum aggregation thresholds and no employee access to raw chats. A separate safety version can link to accounts, for safety only. So Clio gives lifecycle the map: which clusters exist, how big, at what hour. It can't hand over a list of users.

**What the consumer privacy policy says, effective Sep 10, 2026[<sup>19</sup>](https://www.anthropic.com/legal/privacy):**

- Inputs and Outputs are used to provide the service, for safety, and to improve the services and research. Training only if the user allows it: opt-in toggle since Aug 28, 2025; 5-year retention when on, 30 days when off
- Anthropic sends "tailored recommendations about our Services"; direct marketing runs on legitimate interests or consent, with unsubscribe
- the policy doesn't say Inputs and Outputs are used for marketing. Anthropic doesn't sell personal data
- my reading, to confirm with privacy and legal in week 1: suggestions computed inside the product, for that user, sit closest to "providing the service". Exporting a content-derived tag to email or push is a separate legal call per market

**Event spec, draft for data engineering:** Claude Code drafts it from the existing event tables. Who owns it depends on the company's task distribution: it can be owned by me and a Claude agent, or by the data engineer. Agreed at CP2, day 15.

| Event                                            | Properties                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             | Feeds                                  |
|--------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|----------------------------------------|
| conversation_completed                           | surface, model, turns, output_type (AEI's 30+ output categories[<sup>5</sup>](https://www.anthropic.com/research/economic-index-june-2026-report), e.g. explanation, document_report, guidance, recipe, creative_writing, academic_paper, app…); use_context: work / personal / coursework[<sup>17</sup>](https://www.anthropic.com/research/anthropic-economic-index-january-2026-report); interaction_mode: directive, feedback_loop, task_iteration, learning, validation; local_hour, weekday from the device; task_success, Claude's own assessment by classifier[<sup>17</sup>](https://www.anthropic.com/research/anthropic-economic-index-january-2026-report) | clusters, cadence, magic-moment timing |
| file_attached                                    | file_kind                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              | "brings own work" signal               |
| artifact_created                                 | artifact_type                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          | capability adoption                    |
| connector_enabled                                | connector: gmail, calendar, drive…                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     | daily-habit hooks                      |
| limit_hit                                        | limit: 5h / weekly; thread_length_bucket, plan                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         | limit-wall tests, rationing check      |
| upgrade_started / plan_changed                   | trigger: limit_wall, plans_page, email, in_app, card; from_plan, to_plan                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               | paid churn by upgrade trigger          |
| suggestion_shown / suggestion_clicked            | slot, card_id, cluster, holdout_flag                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   | welcome-page tests                     |
| credit_granted / credit_claimed / credit_expired | amount, expiry                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         | one-tap claim test                     |

**User tags, rolling 28 days, recomputed daily:**

| Tag              | Values                                                                                 | Rule                                            |
|------------------|----------------------------------------------------------------------------------------|-------------------------------------------------|
| use_case_primary | code, writing, research, analysis, learning, everyday                                  | most frequent output_type group, min 3 chats    |
| use_case_count   | 1, 2, 3+                                                                               | groups with ≥ 2 chats                           |
| context_mix      | work, personal, mixed                                                                  | work share ≥ P₁ / ≤ P₂                          |
| cadence          | weekday_morning, daytime, evening, weekend                                             | modal local hour band and weekday share         |
| mode_primary     | delegator: directive, feedback_loop; collaborator: task_iteration, validation; learner | AEI interaction modes                           |
| brings_own_work  | yes / no                                                                               | file attached or long paste in first 3 sessions |
| tenure_bucket    | 0–14d, 15–60d, 2–6m, 6m+                                                               | days since signup                               |

Why 28 days: it is 4 full weeks, so every weekday counts the same in cadence, and it stays inside the 30-day retention that applies when training is off (policy table above), so one rule fits every user. The daily recompute keeps tags fresh for the next trigger.

**Labels shared with the Economic Index:** the modes in mode_primary are the ones the Economic Index publishes per task[<sup>16</sup>](https://www.anthropic.com/economic-index). Conversations matched to picking KPIs for digital campaigns run 74% task_iteration; collecting web metrics runs 38% directive and 29% feedback_loop. The output_type groups line up with its artifact types, worldwide: explanation 16.7%, document or report 14.9%, advice 10.7%, analysis or summary 5.6%, email 4.6%, app or website 4.2%, plan or strategy 4.1%. Documents reach 18.7% in Brazil and 22.7% in Indonesia. So lifecycle tags use the same labels as Anthropic's own classifiers.

## 7. Space and channels: what goes where

**Message categories by channel**

| Category                        | What it carries                                                                                | In app                                        | Email                        | Push                                          | Metric                                         |
|---------------------------------|------------------------------------------------------------------------------------------------|-----------------------------------------------|------------------------------|-----------------------------------------------|------------------------------------------------|
| Transactional                   | receipts, plan changes, failed payments, credits and resets granted                            | settings → usage, plans page                  | always sent, one action      | time-bound only: credit expiring, reset ready | claim rate; failed payments recovered          |
| Product                         | new models and features, capability tips                                                       | welcome-screen card, "/" menu, empty states   | digest, one action per email | none                                          | feature tried within 14 days, vs holdout       |
| Personalised, by use case       | cards and starter skills for the declared job or cluster                                       | welcome screen, sidebar "pick up \[project\]" | follow-up after a session    | project waiting                               | sessions from the message; use cases by day 30 |
| Offer: seasonal or at the limit | upgrade at the limit, monthly → annual switch, seasonal moments such as tax time or term start | limit wall, plans page                        | same day if no in-app action | credit expiring only                          | paid conversion net of offer cost, vs holdout  |

Today claude.ai mixes categories in one send: the limit reset sat inside a Claude Code newsletter, section 8, row 2. Proposed rule: one category per message, and the category picks the channel.

**Where each message shows up**

| \#  | Surface                    | Moment                                                               | What it shows                                                                                            | Metric                                                  |
|-----|----------------------------|----------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------|---------------------------------------------------------|
| 1   | Limit wall                 | at the limit                                                         | three honest choices: wait for the reset time, extra usage, upgrade at local price for their own pattern | paid conversion; 60-day retention by upgrade trigger    |
| 2   | Welcome screen             | every session                                                        | cluster cards, see section 10                                                                            | active days / week                                      |
| 3   | Usage meter in chat        | ~70% of a limit, in a long thread                                    | "this thread is long, so each message costs more. Continue in a fresh chat with a summary?" one tap      | messages / week in the Y days after the first limit hit |
| 4   | Survey card                | sign-up, after the first real task, day 7 to 14, after a plan change | one short question set, skippable, section 10                                                            | response rate; survey holdout guardrail                 |
| 5   | "/" menu and command links | any message that names a command; empty states                       | the starter skill for the user's job, section 10                                                         | started, finished, second use within 14 days            |
| 6   | Plans page                 | paying user visits                                                   | their usage this month first; annual Max; downgrade as a link                                            | 30-day downgrade rate                                   |
| 7   | Settings → usage           | credit or reset granted                                              | one-tap claim, expiry date shown                                                                         | claim rate, 60-day retention                            |
| 8   | Sidebar / project list     | return after a gap                                                   | "pick up \[project\]" at the top                                                                         | return within 14 days                                   |
| 9   | Email                      | follow-up and digest                                                 | one action per email, deep-linked                                                                        | clicks to session, lift vs holdout                      |
| 10  | Push                       | time-bound value only                                                | credit expiring, reset available, project waiting                                                        | opens to session within 24h                             |
| 11  | After a good session       | long task finished + 👍                                              | guest pass to share                                                                                      | referral sign-ups                                       |

Ordered by my first-pass priority: reach × how close the surface sits to a value leak. Re-ranked at CP3 from measured leak sizes.

## 8. Message examples from the claude.ai rewrites (my own inbox, last 2 years)

| \#  | Today’s text                                                                      | Trigger                                                             | Push text                                                              | Email subject, button                                                                                     |
|-----|-----------------------------------------------------------------------------------|---------------------------------------------------------------------|------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------|
| 1   | credit email, "redeem in settings", Apr 4, 2026                                   | day of grant, again 3 days before expiry if unclaimed               | Your \$100 credit is ready. Claim it in one tap. It expires Apr 17.    | your \$100 credit expires apr 17, claim \$100 credit                                                      |
| 2   | limit reset inside a Claude Code newsletter, Sep 23, 2026                         | the moment they hit a limit, while the reset is unused              | You hit your limit. You have 1 reset.                                  | out of room? you have 1 limit reset, use my reset                                                         |
| 3   | Fable 5 extension, no button, Jul 7, 2026                                         | only users who haven't tried Fable 5                                | Fable 5 stays in your plan till Sunday. Save it for your hardest task. | you haven't tried fable 5 yet. it's free till sunday, open fable 5                                        |
| 4   | Cowork onboarding, two competing buttons, Aug 12, 2026                            | day 1 after desktop install, Cowork not opened                      | Try Cowork in 3 minutes. Type /setup-cowork.                           | your first cowork task, set up in 3 minutes, start /setup-cowork                                          |
| 9   | "Hit your limit? Max starts at \$100" while the plans page shows R\$550, Feb 2026 | in-app at the 3rd limit hit in 7 days; email same day if no upgrade | You hit the limit 3 times this week. See your price.                   | 3 limit hits this week. here's what pro changes for you, see pro                                          |
| 11  | 11 weeks of silence, Nov 21 → Feb 6                                               | 14 days without a chat, for users who had a weekly habit            | Pick up your 'pricing model' project.                                  | your project is where you left it, open my last project                                                   |
| 12  | welcome + 5-part drip, Jul 2025, strong                                           | day 2 if day 1 had \< 3 messages; branch by declared job            | Your first real task in 2 minutes.                                     | one task, done in 2 minutes, start /create-presentation; the command follows the declared job, section 10 |

All 12 with reasoning: [claudeai.oksanadiu.com/rewrites](https://claudeai.oksanadiu.com/rewrites/). Rule for every message: amount, deadline or the user's own pattern in the first 40 characters; one button; holdout.

<img src="https://claudeai.oksanadiu.com/handbook-img/h2_05_inbox.jpg" width="620" />

<img src="https://claudeai.oksanadiu.com/handbook-img/h2_11_audit_leaks.jpg" width="620" />

Limit-hit message, today vs the rewrite, with the reasoning: [claudeai.oksanadiu.com/rewrites](https://claudeai.oksanadiu.com/rewrites/)

<img src="https://claudeai.oksanadiu.com/handbook-img/h2_09_rewrite_freepaid.jpg" width="620" />

## 9. Experiment engine: incrementality and test design

Permanent testing: every flow has a live test, every test has a sample size and kill signals before launch, and one global holdout measures the whole program.[<sup>20</sup>](https://claudeai.oksanadiu.com/#/tests)

| Element           | Design                                                                                                                                                                                              |
|-------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Global holdout    | H₁, placeholder 7%, range 5–10%. Gets product only, no lifecycle messages. Rotated every H₂ = 90 days, randomized, so no user stays unserved for long                                               |
| Program lift      | program lift = (revenue per user, treated) − (revenue per user, holdout); program value = lift × treated users                                                                                      |
| Split per test    | 50 / 50 until the planned sample, then 90 / 10 to the winner. Lift is read vs control and vs the holdout                                                                                            |
| Primary metric    | one per test, set before launch, see the backlog column below                                                                                                                                       |
| Guardrails        | unsubscribes, refunds and downgrades within 30 days, compute cost per user                                                                                                                          |
| Sample size       | n per arm = 7.849 × \[p₁(1−p₁) + p₂(1−p₂)\] ÷ (p₂ − p₁)², at 95% confidence, 80% power, two-sided                                                                                                   |
| Duration          | each test runs until it reaches its planned sample size. A sequential test lets it stop early once the result is clear, but it runs at least one full week so weekday and weekend users are both in |
| Layers            | a user can be in one test per layer at a time; tests per month per layer = eligible users per month ÷ (arms × n per arm)                                                                            |
| Cost of proof     | holdout cost = users in holdout × lift × value per conversion; value = (conversion test − conversion holdout) × users in test × value per conversion                                                |
| Readout           | weekly: lift vs control and vs holdout, per layer. Stop rules agreed before launch                                                                                                                  |
| Predictive scores | 3-arm test: score-targeted vs rule-targeted vs holdout                                                                                                                                              |

**Coverage: 35 tests across 5 categories**

| Category | Free | Pro | Max / Ultra | Team | Cancelled | Total |
|----------|------|-----|-------------|------|-----------|-------|
| Content  | 5    | 1   | 2           | 1    | –         | 9     |
| Time     | 3    | 2   | –           | –    | 1         | 6     |
| Segment  | 2    | 3   | 1           | 1    | –         | 7     |
| Offer    | 1    | 3   | 2           | –    | 1         | 7     |
| Channel  | 4    | 2   | –           | –    | –         | 6     |

**Backlog, ranked by priority**

The welcome window and its email flows come first, then the limit moment, then the rest in my first-pass priority. The backlog is re-ranked at CP3, day 22, by measured leak size.

| \#  | Test                                                       | Segment                 | Category | Primary metric                               |
|-----|------------------------------------------------------------|-------------------------|----------|----------------------------------------------|
| 1   | Welcome window: cards by job and hour, with the email flow | Free, New / inactive    | Content  | week-2 activation                            |
| 2   | First task in 60 seconds                                   | Free, New / inactive    | Content  | week-2 activation                            |
| 3   | Onboarding track by signup source                          | Free, New / inactive    | Segment  | week-2 activation                            |
| 4   | Nudge T₄ hours after signup                                | Free, New / inactive    | Time     | week-2 activation                            |
| 5   | Limit moment: personal and local                           | Free, At limit          | Content  | 14-day paid conversion                       |
| 6   | Limit offer: in the session vs 1 hour later                | Free, At limit          | Time     | 14-day paid conversion                       |
| 7   | Pro trial week vs direct upgrade                           | Free, At limit          | Offer    | paid at day 30, net of trial cost            |
| 8   | At the cap: upgrade, extra usage, or wait                  | Pro, At cap             | Offer    | monthly upgrade rate, extra usage bought     |
| 9   | What you're not using                                      | Pro, Underusing         | Content  | 60-day retention                             |
| 10  | Annual billing at day T₆                                   | Pro, Good fit           | Offer    | annual plan adoption                         |
| 11  | Downgrade save on the plans page                           | Max, Underusing         | Content  | 30-day downgrade rate                        |
| 12  | Max vs credits, by usage pattern                           | Pro, At cap             | Segment  | revenue per user, 60-day retention           |
| 13  | Reset ready: push vs email                                 | Pro, At cap             | Channel  | sessions within 24 hours of the reset        |
| 14  | Recipes vs feature news                                    | Free, Light             | Content  | weekly active rate                           |
| 15  | What Pro unlocks for your use case                         | Free, Habit             | Content  | 30-day paid conversion                       |
| 16  | Winback: what changed vs a discount                        | Outside, Cancelled pool | Offer    | reactivations net of discount cost           |
| 17  | Annual offer: finding day T₆, 3 candidate days             | Pro, Good fit           | Time     | annual plan adoption                         |
| 18  | Renewal reminder: finding lead time T₇                     | Pro, Underusing         | Time     | 60-day retention                             |
| 19  | Upgrade prompt: in-app vs email                            | Free, Habit             | Channel  | 30-day paid conversion                       |
| 20  | Email + push sequence vs email only                        | Free, Light             | Channel  | weekly active rate                           |
| 21  | Right model for the task                                   | Max, Good fit           | Content  | Fable share of usage; satisfaction guardrail |
| 22  | Winback: finding day T₁₀ after cancel                      | Outside, Cancelled pool | Time     | 90-day winback                               |
| 23  | Ultra vs credits at the weekly cap                         | Max, At cap             | Offer    | revenue per user, retention                  |
| 24  | Shared project templates                                   | Team, Team plan         | Content  | teams adding a seat in 60 days               |
| 25  | Work-pattern vs personal-pattern messages                  | Free, Light             | Segment  | weekly active rate                           |
| 26  | Send at each user's own hour                               | Free, Light             | Time     | weekly active rate                           |
| 27  | One-tap limit reset before renewal                         | Pro, Underusing         | Offer    | 60-day retention                             |
| 28  | Sender name: Claude vs Anthropic Team                      | Free, Habit             | Channel  | click-to-session rate                        |
| 29  | Team plan for work signals                                 | Team, Work signal       | Segment  | Team plans started                           |
| 30  | Guest pass for good-fit users                              | Pro, Good fit           | Segment  | referred paid users per sender               |
| 31  | Heavy builders: the API as the next step                   | Max, At cap             | Segment  | API key created within 14 days               |
| 32  | Early access invite                                        | Max, Good fit           | Offer    | 90-day retention                             |
| 33  | Save offers by predicted uplift vs by rule                 | Pro, Underusing         | Segment  | 60-day retention net of offer cost           |
| 34  | Credit expiry: SMS vs email, India                         | Pro, Underusing         | Channel  | credit claim rate                            |
| 35  | Onboarding on LINE vs email, Japan                         | Free, New / inactive    | Channel  | week-2 activation                            |

Sample size and weeks per test are set at CP3 from measured base rates.

## 10. Growth experiments

Every test: global holdout sized, 95% confidence, 80% power, judged on incremental retention and revenue net of offer cost. Base rates are set at CP3 from measured data; a test whose best case can't pay back is dropped before launch.

**Big bet 1 in detail: welcome-page cards by cluster and hour**

The welcome screen is the only space every user sees every session. Today it holds a greeting, the input and a few prompt chips.

| Cluster tags                | Hour / moment                                  | Card                                                                                                                                 | Why, evidence                                                                                                                                                 |
|-----------------------------|------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------|
| everyday, evening           | 5–7pm local                                    | "what can I cook tonight?" with a fridge-photo button                                                                                | \[S\] recipes 2.3x average at 6pm[<sup>5</sup>](https://www.anthropic.com/research/economic-index-june-2026-report)                                           |
| work, weekday_morning       | 9–11am                                         | "draft replies to today's emails" → connect Gmail if not on                                                                          | \[S\] business correspondence peaks 10–11am; email drafts 7% of work output[<sup>5</sup>](https://www.anthropic.com/research/economic-index-june-2026-report) |
| learning, coursework        | evening, term weeks                            | "quiz me on what we covered yesterday"                                                                                               | \[S\] explanations 20%, educational materials 11% of coursework output[<sup>5</sup>](https://www.anthropic.com/research/economic-index-june-2026-report)      |
| analysis                    | Monday morning                                 | "drop this week's spreadsheet, get the 3 changes that matter"                                                                        | \[S\] analyses / summaries 6% of work output[<sup>5</sup>](https://www.anthropic.com/research/economic-index-june-2026-report)                                |
| code, moving to Claude Code | any                                            | "continue this in Claude Code"                                                                                                       | keeps the account when the surface changes                                                                                                                    |
| everyday, weekend           | Sat–Sun                                        | "plan the weekend / start that side project"                                                                                         | \[S\] personal ~50% on weekends; starting-a-business chats peak on weekends[<sup>5</sup>](https://www.anthropic.com/research/economic-index-june-2026-report) |
| everyday, seasonal          | early April in the US; per-market tax calendar | "tax checklist for this year"                                                                                                        | \[S\] tax clusters 8x on Apr 14[<sup>5</sup>](https://www.anthropic.com/research/economic-index-june-2026-report)                                             |
| new user, no tags yet       | session 1–3                                    | "drop something you're working on" file target first; 4 job chips second; once the survey has the job, its starter skill, section 10 | activation: brings_own_work                                                                                                                                   |

space rules: one slot, one job, max 1 promotional card per screen, cards never quote a past chat, user can hide the row, 10% of users see today's screen as holdout. Measured on: conversations started from cards, use_case_count at day 30, active days per week, W4 retention vs holdout.

**Always-on survey in detail: onboarding and use cases**

It feeds big bet 1 with the declared job, and it is tested like the rest: a survey holdout as the guardrail, and the diagnostic row in the table below checks whether the declared job predicts week-4 retention better than the measured cluster.

The survey form, the surveys that already run, its 7 triggers, the 9 questions and how answers feed segments: [claudeai.oksanadiu.com/#/survey](https://claudeai.oksanadiu.com/#/survey).

**Starter skills in detail: one command, Claude asks the rest**

They feed big bet 1: the welcome window and its email flows offer one starter skill per declared job. The micro test "Type /create-presentation" in the message reads them on their own.

Lifecycle messages today describe features. A starter skill turns a message into one step: the user types one command, Claude asks a few questions and builds the result on the user's own work. That first real result is the magic moment from the definitions, and the message gets shorter: "Type /create-presentation" fits in a push.

**What already ships**

- skills on every plan, Free included, since Feb 11, 2026[<sup>21</sup>](https://www.macrumors.com/2026/02/11/anthropic-claude-more-free-features/); Anthropic's own skills make presentations, spreadsheets, Word documents and PDFs[<sup>22</sup>](https://support.claude.com/en/articles/12512180-use-skills-in-claude)
- typing "/" in chat or Cowork opens a menu of the user's skills[<sup>23</sup>](https://blog.hubspot.com/marketing/claude-cowork-skills)
- Claude builds a new skill through conversation: it asks about the user's process, then writes the skill[<sup>24</sup>](https://academy.claude.com/tutorials/how-to-create-a-skill-with-claude-through-conversation)
- the Cowork onboarding email of Aug 12, 2026 already offered a guided setup where Claude walks the user through it in the conversation. Rewritten, the email leads with "Type /setup-cowork"[<sup>25</sup>](https://claudeai.oksanadiu.com/rewrites/)

Starter skills by job, with what Claude asks, what the user gets, when it is offered and the channel: [claudeai.oksanadiu.com/#/plan](https://claudeai.oksanadiu.com/#/plan).

Rules: one command per message, in the first 40 characters. The link opens claude.ai with the command already typed. Each skill asks 5 questions at most and lets the user drop a file instead of answering. It ends with the result and one next step.

| Metric                               | Formula                                                         | Value |
|--------------------------------------|-----------------------------------------------------------------|-------|
| Start rate                           | users who start the command ÷ users who got the message or card | D₂₃   |
| Finish rate                          | commands that end with a result ÷ commands started              | D₂₄   |
| Second use                           | users who run it again within 14 days ÷ users who finished      | D₂₅   |
| Lift, read in the onboarding big bet | week-2 active days and use cases by day 30, test − holdout      | D₂₆   |

Since I don't have access to actual data, I am replacing it with placeholders and formulas.

Owners: product and engineering build; lifecycle picks the jobs and writes the messages; brand design and copy write the questions. WBS rows 8.5 and 8.6.

**Big bet: the next useful thing, by collaboration style**

Which capability the welcome window and its emails show next follows the user's mode_primary tag, section 6. Shares are conversations matched to each occupation's tasks, May 2026[<sup>16</sup>](https://www.anthropic.com/economic-index).

| Style        | mode_primary               | Conversations matched to                                                                              | Next useful thing to show                                                            |
|--------------|----------------------------|-------------------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------|
| Delegator    | directive, feedback_loop   | \[S\] software developers' tasks 61% automation; collecting web metrics 68%; placing SEO keywords 64% | features that run without the user: Claude Code, Cowork, scheduled tasks, connectors |
| Collaborator | task_iteration, validation | \[S\] editors' tasks 66% augmentation; marketing managers' tasks 62%; picking KPIs 78%                | features that keep context: projects, memory, styles                                 |
| Learner      | learning                   | \[S\] tutors' tasks: reviewing class material 49% learning mode; teaching study skills 46%            | features that teach: the learning style, Research, /quiz-me                          |

Run as its own big bet: one capability at a time, picked by collaboration style, against one fixed order for all. Segment: Free, Light and Habit; Pro / Max, Underusing. Metric: use_case_count at day 30 and 60-day paid retention. Kill if use cases go up and 60-day retention stays flat. It starts once the mode_primary tag is computed, section 6.

**First 60-second tasks, from the most frequent work tasks**

\[S\] share of all conversations, worldwide: find information 4.95%, answer reference questions 3.74%, product advice 2.25%, software help 1.98%, write or change code 1.47%, money questions 1.37%, teaching materials 0.98%, write or edit copy 0.97%, health questions 0.81%, business email 0.76%[<sup>16</sup>](https://www.anthropic.com/economic-index). They seed the first task offered per declared job in big bet 1.

Big bets go in this order: the welcome window and its email flows first, then the limit moment.

| Type       | Test                                                                                                                                         | Segment                                            | Metric                                                   | Compared to                                                             | Kill if                                                                 |
|------------|----------------------------------------------------------------------------------------------------------------------------------------------|----------------------------------------------------|----------------------------------------------------------|-------------------------------------------------------------------------|-------------------------------------------------------------------------|
| big bet    | welcome-page cards by cluster and hour                                                                                                       | All, tags available                                | active days / week, W4 retention                         | control: today's welcome screen                                         | card clicks up, W4 flat vs holdout                                      |
| big bet    | declared jobs at onboarding from the survey, detailed above, + branched first week with one starter skill per job, detailed above            | Free, New / inactive                               | week-2 active days, use_case_count d30                   | control: today's onboarding                                             | branching moves clicks only                                             |
| big bet    | limit wall: fresh chat with summary at ~70%, three choices at the wall                                                                       | Free, At limit; Pro / Max, At cap                  | messages / week Y days after first hit; paid conversion  | control: today's limit message; near-miss users for the rationing check | usage of just-hit users matches near-miss users at 95–99% within 7 days |
| big bet    | one account view across claude.ai, Claude Code, Cowork; "continue in Claude Code" handoff                                                    | Paid, Moved surface                                | retention per account                                    | control: accounts without the handoff                                   | \< 5% of claude.ai churners active on another surface within 30 days    |
| big bet    | the next useful thing by collaboration style, detailed above                                                                                 | Free, Light and Habit; Pro / Max, Underusing       | use_case_count d30, 60-day paid retention                | control: one fixed order for all                                        | use cases up, 60-day retention flat                                     |
| micro      | limit-hit message: own pattern + local price; checked in week 1 against CASH and past tests, WBS 1.5: if it already runs, it leaves the list | Free, At limit                                     | 14-day paid conversion                                   | control: the current limit email                                        | no lift vs current email                                                |
| micro      | one-tap credit claim + expiry reminder                                                                                                       | Paid, with credit                                  | 60-day paid retention                                    | control: the current credit email                                       | claim rate up, retention flat                                           |
| micro      | annual offer at first renewal + card-update flow                                                                                             | Paid, first paid month                             | 12-month revenue per user, involuntary churn             | control: no annual offer at renewal                                     | revenue ≤ control                                                       |
| micro      | "Type /create-presentation" in the message vs today's feature copy                                                                           | Free, Light, declared work or writing              | sessions within 24 hours; skill finished                 | control: today's feature copy                                           | no lift in sessions vs current copy                                     |
| diagnostic | paid churn by upgrade trigger                                                                                                                | Paid, first paid month                             | month-2 paid retention by trigger                        | the upgrade triggers against each other                                 | no gap between triggers                                                 |
| diagnostic | does one over-cautious answer end a use case?                                                                                                | All, a refusal on a benign ask                     | return to that use case in 60 days                       | users without a refusal                                                 | returns match users without one                                         |
| diagnostic | survey holdout: does asking cost activation?                                                                                                 | Free, New / inactive                               | week-2 active days, surveyed vs survey holdout           | the survey holdout, 5% of new users                                     | surveyed users lower at 95% confidence: cut questions                   |
| diagnostic | does the declared job predict week-4 retention better than the measured cluster?                                                             | Free, New / inactive, with Q1 and use_case_primary | week-4 retention by declared job and by use_case_primary | the measured cluster, use_case_primary                                  | no difference: keep the classifier, shorten the survey                  |

Every test is also read against the global holdout, section 9.

## 11. Protection layer

| Tier  | Data                                                                                                                 | Use                                                                                        |
|-------|----------------------------------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------|
| Green | account, plan, billing, usage counts, limit hits, feature events, declared jobs, surface, locale, message engagement | all channels, consent where the law needs it                                               |
| Amber | coarse cluster labels from classifiers, used in product or exported                                                  | in product first; export only after legal sign-off; never quoted back; user can switch off |
| Red   | conversation content, topics, sensitive categories, inferred age or health, minors                                   | never for targeting, copy or ads                                                           |

**Care rule:** \[S\] emotional support is 3.4% and companionship 1.4% of conversations worldwide; emotional support reaches 4.5% in the US and 5.0% in Japan[<sup>16</sup>](https://www.anthropic.com/economic-index). A session the in-product classifier matches to these topics shows no promotional card, nudge or upsell at the limit. The label is used only to hold messages back and stays in the product, as the Red tier says.

**Channel health: sending domain and comms engagement**

| Check             | Formula or rule                                                                                                                                               | Action                                                                 |
|-------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------|
| Sending domain    | SPF, DKIM and DMARC aligned; separate subdomains for transactional and marketing mail; domain and IP reputation in Google Postmaster Tools and Microsoft SNDS | weekly check; marketing sends pause when reputation drops              |
| Spam complaints   | complaints ÷ delivered, per stream, daily                                                                                                                     | the stream pauses above the mailbox providers' published limit         |
| Bounces           | hard bounces ÷ sent, per stream                                                                                                                               | hard bounces suppressed at once                                        |
| Email engagement  | click-to-session rate; unsubscribes ÷ delivered, per send. Opens are read with care: Apple Mail Privacy Protection inflates them                              | users with no session from the last E₁ emails move to a monthly digest |
| Push engagement   | opens to session ÷ delivered; push turned off ÷ delivered, per send                                                                                           | cap per segment; time-bound value only                                 |
| In-app engagement | card dismissed or row hidden ÷ shown                                                                                                                          | a card above the dismiss limit is replaced                             |

Checked weekly from day 6, WBS row 3.3. E₁ is set from the click curve at CP3.

## 12. 45-day plan: checkpoints

30 working days, about 6 weeks, then readouts to day 45. Bold rows in the WBS are the critical path.

| CP  | Working day | Question                                   | Go if                                                                                                         | Outcome                                                          | Decides           |
|-----|-------------|--------------------------------------------|---------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------|-------------------|
| CP1 | 5           | can we start?                              | access works; privacy page signed, incl. in-product and exported cluster labels; CASH mapped                  | day-30 target signed; hours per team agreed; 2 quick tests ready | hiring manager    |
| CP2 | 15          | is the data trusted?                       | user-day table live; event spec from section 6 agreed with data; billing reconciles with finance              | 2 quick tests live since day 10                                  | Data Science lead |
| CP3 | 22          | do we know where retention and value leak? | every placeholder in sections 3–5 replaced with measured data; per-account retention across surfaces measured | top 3 leaks sized; 3 big bets scoped                             | hiring manager    |
| CP4 | 25          | can we measure lift?                       | holdout live; dashboard daily; sample sizes reachable                                                         | quick-test readout: lift vs holdout, or a clear null             | Data Science lead |
| CP5 | 30          | are tests live?                            | 3 big bets + 2 micro live with kill signals; 90-day roadmap v1                                                | 5 tests live; day-30 target met or explained                     | hiring manager    |

Full WBS with owners, days, "done when" and notes: [45-day plan WBS, Google Sheet](https://docs.google.com/spreadsheets/d/1m4pJVW8LHoNQE2SYuejcGrv_lGZDHVRJ-TuDWSOKuAU/edit).

<img src="https://claudeai.oksanadiu.com/handbook-img/h2_wbs_a.jpg" width="620" />

<img src="https://claudeai.oksanadiu.com/handbook-img/h2_wbs_b.jpg" width="620" />

<img src="https://claudeai.oksanadiu.com/handbook-img/h2_wbs_c.jpg" width="620" />

<img src="https://claudeai.oksanadiu.com/handbook-img/h2_wbs_d.jpg" width="620" />

## Sources

1\. [Lenny's Newsletter: Anthropic's \$1B to \$19B growth run, Amol Avasare](https://www.lennysnewsletter.com/p/anthropics-1b-to-19b-growth-run), 2026

2\. [Apptopia: Gen AI chatbots, March 2026 data brief](https://apptopia.com/en/insights/gen-ai-chatbots-march-2026-apptopia-data-brief-claude-gets-traction/), Mar 2026

3\. [Menlo Ventures: 2026 State of Consumer AI](https://www.menlovc.com/perspective/2026-the-state-of-consumer-ai/), Sep 2026

4\. [Fortune: AI subscription retention, Harvard study, NBER w35953](https://fortune.com/2026/12/06/ai-subscription-retention-harvard-study/), Dec 6, 2026

5\. [Anthropic Economic Index, June 2026 report](https://www.anthropic.com/research/economic-index-june-2026-report), Jun 2026

6\. [claude.com pricing](https://claude.com/pricing), Dec 2026

7\. [The Register: OpenAI and Anthropic top lines, Counterpoint](https://www.theregister.com/2026/04/30/openai_anthropic_top_lines_research_counterpoint/), Apr 30, 2026

8\. [TechCrunch: ChatGPT's market share slips below 50%, Sensor Tower](https://techcrunch.com/2026/06/16/chatgpts-market-share-slips-below-50-for-first-time/), Jun 16, 2026

9\. [TechCrunch: Claude's consumer growth surge continues, Similarweb](https://techcrunch.com/2026/03/06/claudes-consumer-growth-surge-continues-after-pentagon-deal-debacle/), Mar 6, 2026

10\. [TechCrunch: Claude's popularity with paying consumers is skyrocketing](https://techcrunch.com/2026/03/28/anthropics-claude-popularity-with-paying-consumers-is-skyrocketing/), Mar 28, 2026

11\. [TechCrunch: Claude is winning over paid consumers, Indagari](https://techcrunch.com/2026/06/25/anthropics-claude-is-winning-over-paid-consumers-a-market-owned-by-chatgpt/), Jun 25, 2026

12\. [Apptopia: Gen AI chatbots, May 2026 data brief](https://apptopia.com/en/insights/gen-ai-chatbots-may-2026-apptopia-data-brief-daus-fall-but-high-frequency-usage-is-sticky/), May 2026

13\. [Yipit: ChatGPT and Claude dual-subscriber retention](https://ask.yipitdata.com/insights/chatgpt-claude-dual-subscriber-retention), Aug 2026

14\. [RevenueCat: AI app retention study](https://www.revenuecat.com/blog/growth/ai-app-retention-study), Aug 18, 2026

15\. [Anthropic Economic Index, March 2026 report](https://www.anthropic.com/research/economic-index-march-2026-report), Mar 2026

16\. [Anthropic Economic Index, data by country, US state, occupation, task and collaboration mode, May 2026 period](https://www.anthropic.com/economic-index), updated Jun 24, 2026

17\. [Anthropic Economic Index, January 2026 report](https://www.anthropic.com/research/anthropic-economic-index-january-2026-report), Jan 2026

18\. [Anthropic privacy center: how Clio analyzes usage patterns](https://privacy.anthropic.com/en/articles/10812588-how-does-clio-analyze-usage-patterns-while-protecting-user-data), updated Mar 16, 2026

19\. [Anthropic privacy policy](https://www.anthropic.com/legal/privacy), effective Sep 10, 2026

20\. [claudeai.oksanadiu.com, experiments page](https://claudeai.oksanadiu.com/#/tests), Dec 2026

21\. [MacRumors: Anthropic's Claude gets more free features](https://www.macrumors.com/2026/02/11/anthropic-claude-more-free-features/), Feb 11, 2026

22\. [Claude Help Center: use skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude), Dec 2026

23\. [HubSpot: Claude Cowork skills, how they work](https://blog.hubspot.com/marketing/claude-cowork-skills), updated Nov 19, 2026

24\. [Claude Academy: create a skill with Claude through conversation](https://academy.claude.com/tutorials/how-to-create-a-skill-with-claude-through-conversation), Dec 2026

25\. [claudeai.oksanadiu.com, rewrites page](https://claudeai.oksanadiu.com/rewrites/), Dec 2026
