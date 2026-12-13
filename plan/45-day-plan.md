# The 45-day plan

Source: [claudeai.oksanadiu.com/#/plan](https://claudeai.oksanadiu.com/#/plan). Full WBS as a sheet: [Claude.ai lifecycle 45-day plan WBS](https://docs.google.com/spreadsheets/d/1m4pJVW8LHoNQE2SYuejcGrv_lGZDHVRJ-TuDWSOKuAU).

- (a) Week 1 includes learning CASH, the growth automation already in place; the plan is re-scoped to plug into it, and existing tables, dashboards and the holdout are reused.
- (b) 30 working days on this chart, about 6 weeks; days 31–45 read out the first tests. Two quick tests on flows already running go live by day 10, so learning starts in week 2.
- (c) Nothing ships before the data is clean, the holdout is on, and each test has its economics signed off, and so on.
- By day 30: 5 tests live, 3 of them product-surface big bets.
- (d) An always-on survey asks new users what they came for from day 18, and starter skills give each job one command to type; both feed the onboarding big bet.
- (e) Bold rows are the critical path.

## Checkpoints

| Day | Checkpoint | Question to ask | Go if | If no-go | Outcome | Decides |
|---|---|---|---|---|---|---|
| 5 | **CP1: ready to start** | can we start? | every access works or has a date, and the inputs are ready. | escalate the blockers, move the data tasks later, and keep the interviews and the audit going. | day-30 target signed; hours per team agreed; 2 quick tests ready | hiring manager |
| 15 | **CP2: data trusted** | is the data trusted? | the user-level table is confirmed, billing totals match finance's own numbers, with finance deciding how close is close enough, and the definitions are signed off. | don't size segments yet; work only with the sources that pass. | 2 quick tests live since day 10; table refreshed daily | Data Science lead |
| 22 | **CP3: leaks ranked** | do we know where value leaks? | the leak map runs on real numbers, and the team agrees on the top 3 leaks. | test only the hypotheses the data already supports. | top 3 leaks sized in $ per month; 3 big bets scoped | hiring manager |
| 25 | **CP4: lift measurable** | can we measure lift? | the holdout is live, the dashboard refreshes daily, and the shortlisted tests can reach their sample sizes. | hold the launch. No test goes out without a holdout. | quick-test readout shows lift vs holdout, or a clear null | Data Science lead |
| 30 | **CP5: tests live** | are tests live? | 5 tests are live with stop rules, 3 of them big bets, and the 90-day roadmap v1 is written. | launch fewer tests. QA and legal review are never skipped. | 5 tests live; day-30 target from 1.8 met or explained | hiring manager |

## Work breakdown structure

8 workstreams, 50 tasks. **Bold** = critical path.

### 1. Access and people

| # | Task | When | Who | Done when | How |
|---|---|---|---|---|---|
| **1.1** | **Request every account, tool and data access from one list; chase daily** | day 1 to 3 | me, hiring manager, IT | every access on the list works or has a date | Request on day 1 from one list, chase daily; anything blocked by day 3 goes to the weekly review. |
| 1.2 | Get the privacy and policy briefing; write allowed signals per market | day 2 to 4 | legal and privacy | one page: allowed / needs consent / off-limits, per market | Before touching data: which signals are allowed, which need consent, which are off limits. |
| 1.3 | Interview ~9 input owners, 30 min each, same 3 questions | day 1 to 5 | me | owner map + top pains | Same three questions to each: what do you own, what is broken, what would you test first. |
| 1.4 | Learn CASH, the growth automation already running; mark where lifecycle plugs in | day 2 to 5 | me, growth engineering | what it sends, to whom, on which trigger | Nothing new gets automated before this. Lifecycle feeds the existing system: hypotheses ranked by money, segments, guardrails, the holdout. |
| 1.5 | Read the last 12 months of tests, readouts, pricing and limit changes | day 2 to 5 | me | “already known” list, so nothing is re-tested | Past readouts, post-mortems, pricing and limit changes. |
| 1.6 | Collect brand, voice and policy materials | day 1 to 6 | brand, communications | one page: tone, allowed claims, words to avoid | Brand guidelines, voice guide, usage policy, past campaigns, launch briefs. Collect first, read, then ask. |
| 1.7 | Keep one question log; close it in batched 15-min calls | day 3 to 9 | me | every question closed or escalated | One running list; 15-minute calls in batches, not one question at a time. |
| **1.8** | **Agree the day-30 target with the hiring manager, in numbers** | day 3 to 5 | me, hiring manager | one line: by day 30, 2 quick-test readouts with lift vs holdout, top 3 leaks sized, 5 tests live incl. 3 big bets | Every checkpoint below has an outcome tied to this target. |
| 1.9 | Agree hours per week with data engineering, analytics and finance | day 2 to 5 | me, hiring manager | named person and hours per team for 30 days, signed at CP1 | 15 rows depend on these teams. Without agreed hours the plan slips quietly. |
| 1.10 | Set up my Claude workflow: Claude Code on the warehouse, Cowork for audits, a readout skill | day 1 to 3 | me | repeatable analysis and readout skills in the team repo | Claude does the first pass on data checks, flow maps and readouts; a person checks and owns the decision. Durations below assume this. |

### 2. Data map and cleaning

| # | Task | When | Who | Done when | How |
|---|---|---|---|---|---|
| **2.1** | **List every source: events, billing, compute cost, message logs, acquisition** | day 3 to 6 | me, data engineer | data map: source, table, owner, freshness, gaps | Events, billing, compute cost, message logs, acquisition source. One row per table. |
| 2.2 | Run quality checks on every source | day 5 to 7 | analyst | issue list with the size of each problem | Claude Code runs the checks: null rates, duplicates, late events, totals reconciled against finance and product dashboards. Analyst reviews. |
| 2.3 | Write and agree 10 cleaning rules | day 7 to 11 | me, Data Science | rules in one doc and in code | Rules live in one document and in code, not in people's heads. |
| 2.4 | Sign off definitions: active, utilization, churn, segment membership | day 8 to 12 | me, Data Science, product | one definition and one owner per metric | Active, utilization, churn, segment membership. |
| **2.5** | **Find the existing user-level table; add plan, usage, limits, sends, source, holdout flag where missing** | day 7 to 12 | data engineering, analyst | one table confirmed as the source, gaps added, refreshed daily | Reuse first. Build only the missing columns. |

### 3. Audit what runs today

| # | Task | When | Who | Done when | How |
|---|---|---|---|---|---|
| 3.1 | Map every email, push and in-app message: trigger, audience, timing | day 3 to 6 | lifecycle operations | flow map by segment and channel | Cowork drafts the map from the message log and CASH configs: trigger, audience, timing, owner. Lifecycle operations checks it. |
| 3.2 | Count sends per user per week, overlap and gaps | day 6 to 8 | analyst | over-mailed segments; segments nobody talks to | From the message log joined to the user table. |
| 3.3 | Check deliverability and channel health | day 6 to 9 | lifecycle operations | inbox placement, opt-out and block rates by channel |  |
| 3.4 | Check the outside audit against the inside view | day 9 to 12 | me | hypotheses kept / dropped | The audit I ran as a user is the starting hypothesis list. |

### 4. Measure the model

| # | Task | When | Who | Done when | How |
|---|---|---|---|---|---|
| 4.1 | Fit survival and hazard curves by source and plan | day 11 to 15 | analyst | time windows T₁–T₁₃ set | Sets every time window in the model. |
| 4.2 | Measure the 5 variables behind the top leak; queue the other 39 | day 13 to 17 | analyst, me | 5 variables measured; the rest scheduled after the first readout | Natural breaks and dose-response curves; see Methodology. The full 44 come after the first readout. |
| **4.3** | **Size segments, KPIs and move rates on real data** | day 15 to 19 | analyst | cube on real numbers; segments merged or split where data says | Some segments will merge, split or disappear. That is the point. |
| **4.4** | **Rerun the profit formula and leak map with finance's compute cost** | day 18 to 22 | me, finance | biggest lever and biggest leak, measured | Compute cost per model comes from finance. |
| 4.5 | Write the leak readout | day 21 to 22 | me | one page for the hiring manager | Ranked list, with what lifecycle can and cannot move. Claude drafts, I check every number. |
| 4.6 | Build the signal table for the predictive layer | day 19 to 24 | data engineer, analyst | daily per-user habit, gap, usage-trend, utilization and limit signals | Feeds the segment rules now and the predictive scores later (churn risk, upgrade propensity, limit forecast, tier fit, Team propensity). Models start after the rules run two cycles. |

### 5. Measurement setup

| # | Task | When | Who | Done when | How |
|---|---|---|---|---|---|
| 5.1 | Confirm the global holdout in CASH; switch one on only if none exists | day 6 to 10 | Data Science, me | holdout confirmed: size, rotation, owner | If one exists, confirm its size and rotation instead. |
| 5.2 | Set test layers and sample-size rules | day 16 to 20 | Data Science | map of which tests can run at once |  |
| 5.3 | Write the readout template and kill signals | day 18 to 21 | me | stop rules agreed before launch | Stop rules agreed before launch. |
| 5.4 | Find the existing growth dashboards; add segment, movement, leak and test views | day 16 to 22 | analyst, Data Science | views added, refreshed daily | Built on the table from 2.5. No new dashboard if one already covers it. |
| 5.5 | Add lifecycle tests to the existing automation health view | day 20 to 24 | growth platform team, analyst | lifecycle tests visible next to CASH tests, with alerts | Tests launched and stopped, win rate against control, lift against the holdout, guardrail breaches, sends per user, opt-outs, cost per test. Alerts when a number leaves its range. |

### 6. Quick tests, big bets, first launch

| # | Task | When | Who | Done when | How |
|---|---|---|---|---|---|
| 6.1 | Ship 2 quick tests on flows already running: the onboarding email flow, then the limit-hit message | day 5 to 10 | me, lifecycle operations | 2 tests live against control by day 10 | Low risk, existing CASH flows, existing holdout. Data work keeps running in parallel. |
| 6.2 | Read out the quick tests | day 17 to 20 | me, analyst | lift vs control and holdout; keep, kill or scale | First proof the measurement works end to end. |
| 6.3 | Scope 3 product-surface big bets with a PM and an engineer, in this order: the welcome window with its email flows, the limit moment, and one from the leak readout | day 12 to 20 | me, product, engineering | 3 bet briefs with design, sample size and cost agreed | Big bets change a surface or a model of the user. ~70% of test effort goes here. The welcome window and its email flows use the survey's declared jobs from 8.4 and one starter skill per job from 8.6. |
| **6.4** | **Shortlist 5 tests from the top leaks: 3 big bets, 2 micro** | day 20 to 23 | me, hiring manager | 5 tests, one per lever where possible | Ranked by measured leak size, sample available and effort. |
| **6.5** | **Model each test: sample, weeks to read, offer and compute cost** | day 22 to 25 | me, analyst, finance | tests whose best case doesn't pay back are dropped | A test whose best case does not pay for itself is dropped here, not after launch. |
| 6.6 | Write control and variant creative | day 23 to 27 | brand design, copy | approved copy per test | Written against the brand page from 1.6. |
| **6.7** | **Build, QA, brand and legal review** | day 25 to 28 | lifecycle operations, brand, legal | tests ready to send |  |
| **6.8** | **Launch the 5 tests against control and holdout** | day 28 to 30 | lifecycle operations | 5 tests live, 3 of them big bets |  |

### 7. Operating rhythm and plan updates

| # | Task | When | Who | Done when | How |
|---|---|---|---|---|---|
| 7.1 | Run the 30-min Friday review; mark each line done / on track / at risk / blocked | every Friday | me, hiring manager | decisions made, blockers cleared, end dates re-forecast | Every Friday: what I learned, what I need, what changes. |
| 7.2 | Hold the go/no-go at each checkpoint | days 5, 15, 22, 25, 30 | me, hiring manager | go, or the no-go action below | The criteria are in the checkpoint table, agreed with the hiring manager. |
| 7.3 | Issue the plan update after each checkpoint; log every change | days 5, 15, 22, 30 | me | new version + change log: date, what changed, why, who decided | v2 day 5: re-scoped to plug into CASH and the flows already running; tasks someone already did are dropped. v3 day 15: tasks added or cut for data gaps; variable list updated. v4 day 22: test backlog re-ranked by measured leak size; assumed numbers replaced in the model. v5 day 30: 90-day roadmap. |
| 7.4 | Write the 90-day roadmap on real data | day 26 to 30 | me | backlog re-ranked: scale, stop, next | What scales, what stops, what comes next. |
| 7.5 | Days 31–45: read out the 5 tests, scale or stop, start the predictive layer | days 31–45 | me, hiring manager | first big-bet readout; this WBS closes on day 45 | 45 calendar days = 30 working days of this chart + the readout weeks. |

### 8. Always-on survey and starter skills

| # | Task | When | Who | Done when | How |
|---|---|---|---|---|---|
| 8.1 | Audit the surveys and skills already running: sign-up questions, the Claude Code session survey, the Enterprise survey card, Anthropic Interviewer, the "/" menu and commands such as /setup-cowork | day 3 to 6 | me, user research, product | survey and skills map: what runs, where answers land, what is missing | Plug in where a survey exists; build only the gaps. Ask for the Interviewer's use-case codes so the survey uses the same ones. |
| 8.2 | Write the survey: 9 questions, 7 triggers, caps; agree the consent line per market | day 7 to 11 | me, user research, legal and privacy | question set and triggers agreed; consent line signed | Answers are declared signals, rung 1 of the signal ladder. Free text is coded into the list and never quoted back. |
| 8.3 | Add survey answers to the user table | day 10 to 14 | data engineering, analyst | declared jobs, context, first-task result and reasons per user, refreshed daily | Built on the table from 2.5. |
| 8.4 | Switch on the sign-up and day-7 questions on the existing card, with a 5% survey holdout | day 14 to 18 | product, engineering, lifecycle operations | live for new sign-ups; holdout flag in the user table | Limit-hit, plan-change and pulse triggers follow once the first two run clean. |
| 8.5 | Pick 5 starter skills by declared job; write the questions each one asks | day 12 to 18 | me, product, brand design, copy | 5 skill briefs: command, questions, result, success event | Built on the skills Claude already ships; /setup-cowork is the model. |
| 8.6 | Build and QA the starter skills; put the command in onboarding messages and welcome cards | day 19 to 26 | product, engineering, lifecycle operations | commands live for the test group inside the onboarding big bet, 6.3 | One command per message, in the first 40 characters; the link opens claude.ai with the command already typed. |
| 8.7 | First survey readout: response rate, declared vs measured jobs, blockers per job | day 24 to 27 | me, analyst | use-case cut added to the segment cube; blockers added to the backlog | From day 30 the survey runs always on: weekly pulse, monthly readout, questions reviewed each quarter. |

## Where the data comes from

Eight sources. Each one replaces a named assumption in this model.

| Source | What exactly | Likely owner | Assumption it replaces |
|---|---|---|---|
| **Event stream** | sessions, limit hits, model used, surface, feature events | data engineering | segment shares, chats per user, model mix |
| **Billing** | plan, start, renewal, upgrades, downgrades, cancels, refunds, extra usage | finance, billing engineering | plan mix, churn, upgrade rates, lifetime value |
| **Compute cost** | cost per token by model, cached vs uncached | finance | the cost factor (now 50% of list price) |
| **Message logs** | every send, channel, open, click, opt-out, by user | lifecycle operations | baselines for every test; frequency caps |
| **Acquisition** | first-touch source per user, campaign, referral | growth marketing | source cohorts and nurture tracks |
| **Experiment setup** | current holdouts, test platform, layers, readout cadence | Data Science | the holdout share and test capacity |
| **Policy** | what data lifecycle may use; consent by market; channel rules | legal and privacy | the green / amber / red tiers |
| **Product roadmap** | limit changes, new plans, pricing tests planned | product | which levers CRM owns vs product |

## How the data gets cleaned

We write ten cleaning rules once, agree them with Data Science, and apply them in code.

1. One person is one id: accounts, devices and emails merged.
2. Staff, test, bot and abuse accounts removed.
3. Plan history kept as it was on each day, never back-filled from today.
4. Refunds, chargebacks, trials and promos separated from paid revenue.
5. Every time stored in UTC and in the user's local time.
6. Duplicate events removed; late events handled by one rule.
7. Message log joined to the user and to the holdout flag; missing sends flagged.
8. Consent and market rules attached to every user.
9. One written definition and one owner per metric.
10. Totals reconciled with finance and product dashboards before anything is trusted.

## People I need

Each one can be a pair: Claude does the first pass, the person checks it and owns the decision, so every result is verified before anyone acts on it. Or an internal system that already replaced the role.

| Role | For | Ask | Claude |
|---|---|---|---|
| **Hiring manager** | priorities, decisions, unblocking | 30 min a week | prepares the weekly one-pager and the decision list |
| **Data scientist or growth analyst** | curves, variables, test readouts | about half of one person for 6 weeks | writes the queries and first readouts; the analyst checks the numbers |
| **Data engineer** | the user table and its pipelines | about 2 weeks | drafts the table spec and the data-quality checks |
| **Lifecycle operations** | messaging platform, triggers, QA, launch | ongoing partner | maps flows and drafts QA checklists |
| **Product manager, growth or monetization** | limits, plans, paywall moments; who owns which lever | 1 hour a week | summarises roadmap and past readouts |
| **Finance** | compute cost per model, margins, fees | 2 sessions | builds the cost model for finance to confirm |
| **Brand design and copy** | brand and voice onboarding in week 1; creative for the first tests | materials + 1 call, then about 1 week in weeks 5–6 | drafts copy variants inside the brand rules; brand approves |
| **Legal and privacy** | data use and consent by market, test review | briefing + reviews | pre-checks each test against the policy page; legal signs off |
| **Support and user research** | cancel reasons, user words, the always-on survey | 1 session + export, then a few hours a week on the survey | clusters tickets, cancel reasons and survey answers; research validates |

## Access and connectors

By type of system; the names depend on the stack in place.

| System | Access level | Used for |
|---|---|---|
| **Data warehouse** | read access, SQL | everything |
| **Product event analytics** | read | signals, curves |
| **Billing and subscriptions** | read | plans, churn, revenue |
| **Compute cost reporting** | read, via finance | the cost side of the formula |
| **Messaging platform: email, push, in-app** | admin for flows | audit and tests |
| **Experimentation platform and the existing growth automation** | create and read tests | holdout, layers, how automated tests are run |
| **Dashboard tool** | build | the daily page |
| **Support tickets and cancel survey** | read | reasons to leave |
| **Survey card and Anthropic Interviewer results** | create surveys, read answers | onboarding and use-case answers |
| **Brand guidelines, voice guide, past campaigns** | read | tone, claims, what never to send |
| **Past readouts and internal docs** | read | what is already known |
| **Claude connected to the warehouse and docs** | analysis and drafts | speed |
