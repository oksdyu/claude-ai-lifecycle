# Case 3: the limit moment

Concept by Oksana. Status: in review. Build starts once the items under "Before engineering starts" are closed.

A free user who hits the limit has just used Claude enough to need more. Today that user hits a wall with one upgrade button, and the follow-up email quotes a price in dollars that doesn't match the plans page in their market ("Hit your limit? Max starts at $100/month" while the plans page in Brazil shows R$550, Feb 2026). This case changes the moment in three places:

- before the limit: at ~70% of a session's limit in a long chat, a meter offers a fresh chat with a summary, so each message costs less
- at the limit: honest choices. Free: Pro at the local price, or wait for the reset. Pro at its cap: wait, usage credits, or Max. In a chat the classifier matches to emotional support or companionship, no upsell at all
- after the limit: at the 3rd hit in 7 days, the same-day push (mobile users only) and email from the strategy's rewrite #9, with a forecast of the next block from the user's own week (work afternoons or personal evenings), so they can plan around it; a reset reminder only for users who asked for one

It runs as the second big bet, after the welcome window: the new limit moment against today's limit message. Free → paid within 14 days decides it, and messages per week must not drop.

- Prototype: [canvas, row "Case 3", 3 screens](https://claude.ai/artifact/68iDgQix7Pi4ukfyupXDx9)
- Test dashboard: [the limit moment](https://claude.ai/artifact/PfQRUvjrLPnkGjSQbFfc6M)
- Strategy: handbook section 5 (segments Free At limit, D₁₆; Paid At cap, D₁₉), section 7 (surfaces 1 and 3: limit wall, usage meter), section 8 row 9 (today's message and the rewrite), section 10 (big bet row and kill rule), section 11 (care rule)
- Plan tasks: 1.5 (past limit and pricing changes), 2.5 and 4.6 (limit and usage signals in the user and signal tables), 5.1 to 5.4 (holdout, test layers, kill signals, dashboard), 6.1 (quick test on today's limit-hit message), 6.3 to 6.5 (big bet scope, shortlist, sample and cost), 6.6 and 6.7 (copy, QA, legal), 6.8 (launch), 7.5 (readout)

## Documents

| File | For | What it answers |
|---|---|---|
| [prd.md](prd.md) | everyone | problem, goal, scope, who enters, requirements with acceptance criteria |
| [design-spec.md](design-spec.md) | design, web engineers | the meter, the wall variants, push and email, states, copy deck |
| [instrumentation.md](instrumentation.md) | engineers, data | assignment, events, properties, the cohort table |
| [experiment.md](experiment.md) | data science | arms, entry, metrics, rationing check, sample size, decision rules |
| [rollout.md](rollout.md) | engineering, PM | flag, stages, gates, kill switch, launch checklist |
| [dashboard/](dashboard/) | data | query for the cohort table, how the dashboard connects |
| [screens/](screens/) | everyone | images of the prototype |

## Before engineering starts

Ready:

- three flows for desktop web, clickable: long chat → fresh chat; the wall for free, for Pro at its cap, and under the care rule; today's email next to the rewrite
- entry rule, metrics, rationing check, decision rules, rollout stages
- event list and the query that builds the readout table
- dashboard that fills in once the table is connected

Missing, with who closes it:

| # | Missing | Why it blocks | Owner | Plan |
|---|---|---|---|---|
| 1 | Decisions D1 to D8 below | requirements depend on them | me, product | 6.3 |
| 2 | Share of the session limit used, and a long-thread flag, available to the client during a chat | the meter can't show without them; both arms need them to log entry | web engineering, inference platform | 4.6 |
| 3 | The summary step: Claude writes a short summary of the long chat into the new chat's input | the fresh chat is empty without it; the summary costs compute too | product, ML engineering | 6.3 |
| 4 | Local price on the wall and in the email, from the same source as the plans page, per market and currency | today's email and plans page disagree; the rewrite depends on one price | billing, pricing | 1.5 |
| 5 | One-tap usage credits from the wall for Pro and Max, with the monthly spend cap the user sets[^credits] | today credits are turned on in settings | billing, web engineering | 6.3 |
| 6 | Protected-chat check at render time (same signal as case 2) | the care rule: no upsell at the limit in those chats | ML engineering, trust and safety | 6.7 |
| 7 | Same-day push and email in CASH, suppressed when the user upgrades in-app; reset reminder only after "Wait" or "Remind me" | the follow-up can't run without the flow and the suppression | lifecycle operations | 6.7 |
| 8 | Mobile web, iOS, Android and desktop app layouts; dark mode | only desktop web is drawn | product design | 6.3 |
| 9 | Final copy for the meter, the wall variants, push and email, in launch languages | lines marked draft in the copy deck | brand design, copy | 6.6 |
| 10 | Baseline 14-day free → paid rate for entering users, the smallest lift worth shipping, and Y | sample size N can't be set without them | data science | 6.5 |
| 11 | Events logged in both arms, including the 70% and 90% moments in the control arm | entry and the rationing check are wrong without them | web engineering, data engineering | 5.4 |
| 12 | Dashboard connected to the warehouse table, with an owner | it shows placeholders until then | analyst | 5.4 |
| 13 | Share the prototype and the dashboard with the team | both are private to me today | me | 6.3 |
| 14 | Legal sign-off for naming the kind of work ("research chats") in push and email, an amber-tier label in handbook section 11 | without it, push and email keep only the count | legal and privacy | 1.2 |

## Decisions needed

| # | Decision | Options | My recommendation |
|---|---|---|---|
| D1 | What decides the test | free → paid within 14 days, with messages per week as a must-not-drop; messages per week in the Y days after | free → paid within 14 days (D₁₆, the At limit segment's metric); messages per week read alongside and must not drop |
| D2 | Y, the window for messages per week and for Pro or Max moving up | 7, 14 or 28 days | 14 days, the same window as D₁₆ |
| D3 | When the meter shows | ~70% of the session limit in a long thread (as drafted); another share; every thread | 70% and only in threads above a length set from data at 4.6, so short chats never see it |
| D4 | The free wall | two choices, Pro or wait (as drawn); add usage credits for free users | as drawn: usage credits are on paid plans today[^credits], so a free option means a billing change outside this test |
| D5 | Max users at their cap | the same wall with Ultra as the upgrade; wait and credits only | the same wall with Ultra |
| D6 | Control arm if the 6.1 quick test changes today's limit-hit message | today's message at launch, including a 6.1 winner; the message as of today | the message live at launch, so the test reads the change in the surface |
| D7 | Users who are also in case 1 or case 2 tests | assigned independently, other arms kept as columns; excluded | independent assignment (5.2 test layers) |
| D8 | Shares H, S₁, S₂ and stage lengths T₀ to T₂; platforms in the first test | set from traffic and N; meter and wall on desktop web, email for all, push on mobile users | set at 6.5; desktop web for in-app, with the email and push rule from rewrite #9 |

[^credits]: Usage credits are for paid plans (Pro, Max, Ultra), billed at API rates up to a monthly spend limit the user sets, https://support.claude.com/en/articles/12429409
