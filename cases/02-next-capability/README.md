# Case 2: the next capability, picked by collaboration style

Concept by Oksana. Status: in review. Build starts once the items under "Before engineering starts" are closed.

Most users touch a small part of Claude. People work with Claude in different ways: some hand the task over, some work it through together, some use Claude to learn. In the Economic Index, 48.6% of conversations are automation (the person hands the task to Claude) and 51.4% augmentation (the person stays in the task)[^aei]. This case shows each user one card, under an answer, with the next capability that fits how they just worked:

- delegator (directive, feedback loop): schedule this task
- collaborator (task iteration, validation): keep this in a project
- learner (learning): turn on Learning

It runs as a big bet with three arms: card by style, the same card from one fixed order for everyone, and no card. Active in week 4 decides it.

- Prototype: [canvas, page "Case 2", 3 screens](https://claude.ai/artifact/68iDgQix7Pi4ukfyupXDx9)
- Test dashboard: [next capability by style](https://claude.ai/artifact/MVmPi3LjwRPkNSCXjzNgJK)
- Strategy: handbook section 10, "The next useful thing, by collaboration style"; style tag mode_primary in section 6
- Plan tasks: 1.2 (privacy briefing, days 2 to 4), 2.5 and 4.6 (style tag in the user and signal tables), 5.1 and 5.2 (holdout and test layers), 6.3 and 6.4 (big bet scope and shortlist), 6.5 (sample and cost), 6.6 and 6.7 (copy, QA, legal), 6.8 (launch), 7.5 (readout)

## Documents

| File | For | What it answers |
|---|---|---|
| [prd.md](prd.md) | everyone | problem, goal, scope, eligibility, requirements with acceptance criteria |
| [design-spec.md](design-spec.md) | design, web engineers | the card, the three flows, states, copy deck, accessibility |
| [instrumentation.md](instrumentation.md) | engineers, data | assignment, events, properties, the cohort table |
| [experiment.md](experiment.md) | data science | arms, assignment, metrics, sample size, decision rules |
| [rollout.md](rollout.md) | engineering, PM | flag, stages, gates, kill switch, launch checklist |
| [dashboard/](dashboard/) | data | query for the cohort table, how the dashboard connects |
| [screens/](screens/) | everyone | images of the prototype |

## Before engineering starts

Ready:

- three flows for desktop web, clickable, with a switch that shows the fixed-order card
- eligibility rule, metrics, decision rules, rollout stages
- event list and the query that builds the readout table
- dashboard that fills in once the table is connected

Missing, with who closes it:

| # | Missing | Why it blocks | Owner | Plan |
|---|---|---|---|---|
| 1 | Decisions D1 to D8 below | requirements depend on them | me, product | 6.3 |
| 2 | A per-conversation interaction-mode label in production (directive, feedback loop, task iteration, validation, learning), its accuracy checked on a labelled sample | no style tag, no eligibility | data science, ML engineering | 4.6 |
| 3 | Privacy review: using that label to pick what the UI shows, per market | the card can't ship without it | legal and privacy | 1.2 |
| 4 | Protected-chat check: the classifier signal for emotional support and companionship available at render time | no card may show in those chats | ML engineering, trust and safety | 6.7 |
| 5 | Confirm how Learning ships at launch: styles are moving to skills, and Learning is kept as a skill[^learn] | the learner card's button and copy depend on it | product | 6.3 |
| 6 | Upgrade step inside the schedule dialog for free users (scheduled tasks are on paid plans[^sched]) | the delegator flow on free needs a checkout entry point | web engineering, billing | 6.3 |
| 7 | Mobile web, iOS, Android and desktop app layouts; dark mode | only desktop web is drawn | product design | 6.3 |
| 8 | Final copy for the three cards, the fixed-order card and the dialogs, in launch languages | all copy is draft | brand design, copy | 6.6 |
| 9 | Baseline week-4 active rate for eligible users and the smallest lift worth shipping | sample size N can't be set without them | data science | 6.5 |
| 10 | Events logged, including exposure for the no-card arm | the readout is wrong without them | web engineering, data engineering | 5.4 |
| 11 | Dashboard connected to the warehouse table, with an owner | it shows placeholders until then | analyst | 5.4 |
| 12 | Share the prototype and the dashboard with the team | both are private to me today | me | 6.3 |

## Decisions needed

| # | Decision | Options | My recommendation |
|---|---|---|---|
| D1 | Which big-bet slot this takes | the third slot in 6.3 ("one from the leak readout"); a fourth big bet | the third slot, unless the leak readout (4.5) ranks another leak higher |
| D2 | Fixed order for the control arm | projects first, then connectors, then research; the order product would ship by default | projects first: on every plan, and it makes the collaborator row a built-in check (same card in both arms, lift should be zero) |
| D3 | Free delegators | scheduled task with an upgrade step (as drawn); a capability on the free plan | as drawn: the card ties a task the user already hands over to a paid feature; free → paid is read by style |
| D4 | What decides the test | active in week 4; free → paid by day 30 | active in week 4; free → paid is watched |
| D5 | Eligibility thresholds | 3+ labelled chats in the last 14 days, 60%+ in one style (as drafted); other values | as drafted, then checked on real data at 4.6 |
| D6 | After "Not now" or × | no capability card for 30 days; never again | 30 days |
| D7 | Users who are also in case 1's test | assigned independently, case 1 arm kept as a column; excluded | independent assignment (5.2 test layers) |
| D8 | Shares H, S₁, S₂ and stage lengths T₀ to T₂; platforms in the first test | set from traffic and N; web only | set at 6.5; web only |

[^aei]: Anthropic Economic Index, conversations Apr–May 2026, https://www.anthropic.com/economic-index
[^sched]: "available on all paid plans (Pro, Max, Ultra, Team, and Enterprise)", https://support.claude.com/en/articles/13854387-schedule-recurring-tasks-in-claude-cowork
[^learn]: https://support.claude.com/en/articles/10181068-styles-are-moving-to-skills
