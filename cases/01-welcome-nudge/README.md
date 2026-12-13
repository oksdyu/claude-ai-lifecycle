# Case 1: welcome nudge

concept by Oksana · status: in review. Build starts once the items under "Before engineering starts" are closed.

New free users land on an empty welcome page. They have to know what to ask. This case adds five chips under the input. A chip puts a ready prompt in the input, the user sends it, and gets a first useful answer in under a minute. A user who doesn't start a chat on day 1 gets the same chips by push and email on day 2. The change runs against a holdout, and free → paid by day 30 decides it.

- Prototype: [canvas, 3 screens](https://claude.ai/artifact/68iDgQix7Pi4ukfyupXDx9)
- Holdout dashboard: [welcome nudge · holdout test](https://claude.ai/artifact/EZh9aEHnFVkmdRGpJ3jvQ2)
- Plan tasks: 6.1 (onboarding email quick test, days 5 to 10), 6.3 (big bet brief, days 12 to 20), 5.1 (holdout, days 6 to 10), 6.5 (sample and cost, days 22 to 25), 6.6 and 6.7 (copy, QA, legal, days 23 to 28), 6.8 (launch, days 28 to 30), 7.5 (readout, days 31 to 45)

## Documents

| File | For | What it answers |
|---|---|---|
| [prd.md](prd.md) | everyone | problem, goal, scope, requirements with acceptance criteria |
| [design-spec.md](design-spec.md) | design, web and app engineers | screens, states, behaviour, copy deck, accessibility |
| [messaging.md](messaging.md) | lifecycle operations | day-2 push and email: trigger, suppression, links |
| [instrumentation.md](instrumentation.md) | engineers, data | events, properties, exposure logging, the cohort table |
| [experiment.md](experiment.md) | data science | arms, assignment, metrics, sample size, decision rules |
| [rollout.md](rollout.md) | engineering, PM | flag, stages, gates, kill switch, launch checklist |
| [dashboard/](dashboard/) | data | query for the cohort table, how the dashboard connects |
| [screens/](screens/) | everyone | images of the prototype |

## Before engineering starts

Ready:

- flow and screens for desktop web, clickable
- metrics, decision rules, rollout stages
- event list and the query that builds the readout table
- dashboard that fills in once the table is connected

Missing, with who closes it:

| # | Missing | Why it blocks | Owner | Plan |
|---|---|---|---|---|
| 1 | Decisions D1 to D6 below | requirements depend on them | me, product | 6.3 |
| 2 | Mobile web, iOS, Android and desktop app layouts; dark mode | only desktop web is drawn | product design | 6.3 |
| 3 | Final copy for chips, prompts, push and email, in launch languages | prompts and messages are drafts | brand design, copy | 6.6 |
| 4 | Confirm the URL parameter that prefills the input (add one if none exists) | email and push links need it | web engineering | 6.3 |
| 5 | Baseline free → paid rate and the smallest lift worth shipping | sample size N can't be set without them | data science | 6.5 |
| 6 | Free-tier capacity and compute cost of extra first messages | a test that doesn't pay back is dropped | finance, capacity | 6.5 |
| 7 | Events logged, including exposure for the holdout | the readout is wrong without them | web engineering, data engineering | 5.4 |
| 8 | Use-case classification source for "2+ use cases by day 30", and privacy review of its use | one secondary metric depends on it | data science, privacy | 2.5 |
| 9 | Legal review of push and email, consent per market | messages can't send without it | legal | 6.7 |
| 10 | Dashboard connected to the warehouse table, with an owner | it shows placeholders until then | analyst | 5.4 |
| 11 | Plan update: workstream 8 (survey, starter skills) no longer feeds this case | task 6.3 still says it does | me | 7.3 |
| 12 | Share the prototype and the dashboard with the team | both are private to me today | me | 6.3 |

## Decisions needed

| # | Decision | Options | My recommendation |
|---|---|---|---|
| D1 | Chip set | same five for everyone · by market or language · by declared job later | same five for everyone in the first test |
| D2 | Follow-up chips under the first answer | fixed per chip (as drawn) · written by the model each time | written by the model, if the suggestion widget that connectors use can run in a normal chat; fixed otherwise |
| D3 | Day-2 nudge vs the existing onboarding email that day | replace it · add to it | replace it, so the nudge arm gets no more messages than the holdout |
| D4 | Platforms in the first test | web only · web and apps | web only; apps after the readout |
| D5 | Holdout share H, stage shares S₁ and S₂, stage lengths T₀ to T₂ | set from traffic and N | set at 6.5 |
| D6 | Users in the global holdout (5.1) | excluded · included | excluded from both arms |
