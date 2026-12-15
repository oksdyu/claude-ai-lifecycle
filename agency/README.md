# CRM agency: 8 agents run the 45-day plan

A Claude Code plugin. Eight agents run a lifecycle CRM plan the way an agency would, with a Kanban board the account manager keeps clean. The playbook and the plan ship with it; you add inputs and connectors. Agents do the first pass, and a named person signs each output.

![architecture](architecture.png)

The shipped playbook and plan are my claude.ai lifecycle strategy: [the site](https://claudeai.oksanadiu.com), [the 45-day plan](https://claudeai.oksanadiu.com/#/plan). Swap in your own `plan.json` and `playbook.md` and the same team runs your plan.

## Install

```bash
# download and unzip crm-agency.zip, then from your project folder:
claude --plugin-dir ./crm-agency
```

Inside Claude Code:

```
/crm-agency:setup sandbox     # workspace, board, synthetic data
/crm-agency:run 1             # plan day 1
```

Leave out `sandbox` to run on your own data; fill `agency/reference/connectors.md` first.

## Agents

One agent owns each checkpoint. All 50 plan tasks have one owner.

| # | Agent | Does | Owns (plan rows) | Gate | Signs |
|---|---|---|---|---|---|
| 1 | Account manager | runs the plan day by day: dispatches cards, chases access, question log, Friday one-pager, checkpoint packs, plan updates; keeps the Kanban board clean | 1.1, 1.3, 1.7, 1.8, 1.9, 7.1, 7.2, 7.3 | CP1, day 5 | lifecycle lead, hiring manager |
| 2 | Data engineer | data map, quality checks, 10 cleaning rules, definitions, user-level table, signal table | 2.1, 2.2, 2.3, 2.4, 2.5, 4.6, 8.3 | CP2, day 15 | data engineer |
| 3 | Analyst | survival curves, segment sizes, holdout, sample sizes, dashboards, every readout vs control and holdout | 4.1, 4.2, 4.3, 5.1, 5.2, 5.3, 5.4, 5.5, 6.2, 7.5, 8.7 | CP4, day 25 | data scientist |
| 4 | CRM strategist | past readouts, profit formula, value-leak map, big-bet scopes, test shortlist and economics, 90-day roadmap | 1.5, 3.4, 4.4, 4.5, 6.3, 6.4, 6.5, 7.4 | CP3, day 22 | lifecycle lead, PM, finance |
| 5 | Creative | brand page, control and variant copy, survey wording, starter-skill briefs, screen concepts | 1.6, 6.6, 8.2, 8.5 |  | brand design and copy |
| 6 | Guardrail | checks every output before a person sees it: house rules, number rules, data tiers, care rule, consent per market | 1.2 |  | legal and privacy |
| 7 | Technical specialist | connects every system, syncs segments into the messaging platform, turns each brief into a build spec, builds email, push and in-app, tests on real inboxes and devices | 1.10, 6.1, 6.7, 8.4, 8.6 |  | growth engineering |
| 8 | Lifecycle ops | maps the growth automation and live flows, sends per user, deliverability; pre-launch checks, launch after the ok | 1.4, 3.1, 3.2, 3.3, 6.8, 8.1 | CP5, day 30 | lifecycle operations |

## How a test moves

1. account manager dispatches cards that are due and unblocked
2. data engineer → clean table → analyst, strategist
3. analyst → sizes, curves, sample sizes → strategist
4. strategist → test brief: segment, metric, sample, economics, stop rules → creative
5. creative → copy for each arm → guardrail
6. guardrail → pass or a fix list → technical specialist
7. technical specialist → build spec, segments, builds, device tests → person's ok
8. lifecycle ops → pre-launch check, launch → analyst
9. analyst → readout vs control and holdout → strategist re-ranks → account manager updates the board

Each handoff is a file in `agency/outputs/<card>/`, linked on the card, and the card moves one column.

## Kanban board

Every task and every test is a card, and the board is the only place for status. `agency/state/board.json`, rendered to `agency/state/board.md`; mirror it to a GitHub Projects board with `board.py sync-github OWNER/REPO --project N`.

- columns: backlog, ready, in progress, guardrail, sign-off, done
- card: plan row, owner agent, signer, due day, done-when, health (on track, at risk, blocked), linked output
- agents move their own cards; only the account manager moves a card to done, after the signer's ok
- recurring tasks get one card per occurrence; tests get their own cards, labelled `test`
- the account manager checks the board daily: every card has an owner, a signer and a due day; an overdue card is at risk or blocked with a reason; a blocked card names who unblocks it; every change goes in the log

## Inputs you provide

- day-30 target and the named owner per team
- access list: who grants what, by when
- policy briefing: allowed, needs consent, off limits, per market
- brand and voice guide, allowed claims, past campaigns
- last 12 months of test readouts, pricing and limit changes
- product roadmap: planned limit, plan and pricing changes

## Rules

- house rules bind every agent (`template/reference/house-rules.md`)
- read only by default; the technical specialist, lifecycle ops and the analyst write to live systems only after a person's ok
- nothing ships, posts or sends without the named person's ok on the card
- builders don't review their own work: every output passes the guardrail first
- a no-go at a checkpoint runs the plan's no-go action

## Sandbox

`sandbox/generate.py` builds a SQLite warehouse with 60 days of synthetic users, usage, billing, sends and a global holdout, with the kinds of data problems a real warehouse has. `sandbox/simulate.py` plays the messaging platform: it runs each launched test on a new synthetic cohort. Every number in the sandbox is made up.

## Dry run

The team ran once on sandbox data: 17 cards, one test from brief to readout. What happened and what it changed: [examples/sandbox-run](examples/sandbox-run/README.md).

## Files

```
.claude-plugin/plugin.json
agents/            8 agents
skills/setup       /crm-agency:setup [sandbox]
skills/run         /crm-agency:run <plan day>
scripts/board.py   the Kanban board
sandbox/           generate.py, simulate.py, synthetic client inputs
template/          reference (house rules, board rules, connectors, plan, playbook) and empty state files
examples/          the sandbox dry run
architecture.html  source of architecture.png
```

Built by Oksana Diu.
