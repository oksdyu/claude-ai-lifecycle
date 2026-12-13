# claude.ai In-app Notifications

how the space inside the app is used, how to improve it, how to measure it

Prepared by: Oksana Diu<br>
Date: 10 December 2026<br>
Data sources: Claude Help Center, my own claude.ai account and inbox, r/ClaudeAI, Anthropic Economic Index

Slides as PDF: [claude_ai_in_app_notifications_v2.pdf](claude_ai_in_app_notifications_v2.pdf)

## Deck roadmap

| | | |
|---|---|---|
| 01 | **In-app space today** | Every surface where the app talks to the user: banners, limit messages, credits, settings, plans page, welcome screen, emails the app triggers. |
| 02 | **Value leaks** | Where the user meets a message and the value of the plan or the product stays unseen. |
| 03 | **Space rules** | Who gets the space, when, and how much of it. One slot, one job. |
| 04 | **Improvements by surface** | The welcome screen, the limit moment, long threads, credits and resets, the plans page. |
| 05 | **Measurement** | Holdouts, incrementality, metrics per surface, guardrails, sample size. |
| 06 | **Tests and plan** | In-app test backlog ranked by priority, checkpoints for the first 45 days. |

Full strategy: Claude.ai Lifecycle Marketing Strategy v2 and the CRM Handbook[<sup>8</sup>](https://docs.google.com/document/d/1d58R5ILLoQsU-iQnDOFtU6sPTp45bfiJ1Sl-C8qcTyE)[<sup>9</sup>](https://docs.google.com/document/d/17fwJfVOkVOVBGzJJ9FZQAx1HGnnnFqPFIbJ2QSNJKA4)

## Deck objectives

**OBJECTIVE**<br>
Show how the notification space inside claude.ai is used today, where value leaks, and how to turn each message into a measured step for the user: activation, retention, monetization.

**SCOPE**<br>
In-product messages (banners, limit and credit notices, errors, settings, plans page, welcome screen) and the emails and pushes the product triggers from them. Newsletters and campaigns are out of scope.

**OUTPUT**<br>
A surface map with copy as it is today, value leaks, space rules, improvements per surface, a measurement design with holdouts, and an in-app test backlog.

Number rule: every number is sourced [S], a public benchmark [B], or left as "no data". No modelled user counts or $ sizes until claude.ai's own data replaces them.

## 01 In-app space today

*Surface inventory*

### What the app says around usage limits

| Surface | When it shows | What it says today (exact wording) | Next step offered in the message |
|---|---|---|---|
| Usage warning | approaching the 5-hour or weekly limit | "Approaching session limit" / "Approaching weekly limit"; may add "You've used X% of your weekly limit"[<sup>1</sup>](https://support.claude.com/en/articles/12466728-understanding-claude-error-messages) | none in the text |
| Limit reached | limit hit, usage credits off | "5-hour limit reached - resets [time]" / "You've reached your weekly limit. It resets [day] at [time]."[<sup>1</sup>](https://support.claude.com/en/articles/12466728-understanding-claude-error-messages) | wait for the reset |
| Credits take over | limit hit, usage credits on | "5-hour limit resets [time] - continuing with usage credits" / "Now using credits. Your plan limit resets [day] at [time]"[<sup>1</sup>](https://support.claude.com/en/articles/12466728-understanding-claude-error-messages) | none; work continues on credits |
| Length limit | message too big for the chat | "Your message will exceed the length limit for this chat. Try attaching fewer or smaller files or starting a new conversation."[<sup>1</sup>](https://support.claude.com/en/articles/12466728-understanding-claude-error-messages) | start a new conversation (no summary carried over) |
| Capacity | temporary capacity constraints | "Due to unexpected capacity constraints, Claude is unable to respond to your message. Please try again soon."[<sup>1</sup>](https://support.claude.com/en/articles/12466728-understanding-claude-error-messages) | try again |
| Settings → Usage | only when the user goes there | usage dashboard, usage credits toggle, "Buy usage credits", "Adjust limit", auto-reload (web only)[<sup>2</sup>](https://support.claude.com/en/articles/12429409-extra-usage-for-paid-claude-plans) | the user has to find it |

**Insight 1:** Every limit message gives a state and a clock. None of them names a choice (wait, credits, upgrade) or the user's own pattern. The help center notes the "approaching" notice "can look like a cutoff when it isn't" once credits take over[<sup>2</sup>](https://support.claude.com/en/articles/12429409-extra-usage-for-paid-claude-plans).

### Other surfaces that carry messages

| Surface | Who sees it | What it holds today | Source |
|---|---|---|---|
| Welcome screen | every user, every session | a greeting, the input and a few prompt chips | my strategy v2[<sup>8</sup>](https://docs.google.com/document/d/1d58R5ILLoQsU-iQnDOFtU6sPTp45bfiJ1Sl-C8qcTyE) |
| Plans page | paying user who visits | on Max, the loudest button on the Pro card is "downgrade to pro"; no annual option on Max while Pro gets "save 17%" | my audit[<sup>3</sup>](https://claudeai.oksanadiu.com/rewrites/) |
| Limit-hit email | free user after a limit hit | "Hit your limit? Max starts at $100" while the plans page in the same market shows R$550 | my audit[<sup>3</sup>](https://claudeai.oksanadiu.com/rewrites/) |
| Credit and reset emails | paying users with a grant | "go to settings → usage" before a deadline; the reset is forfeited if you cancel first; no reminder seen before either deadline | my audit[<sup>3</sup>](https://claudeai.oksanadiu.com/rewrites/) |
| Upgrade emails | free users | "you were exploring our plans" (Oct 2025) and "hit your limit?" (Feb 2026): no usage, no use case | my audit[<sup>3</sup>](https://claudeai.oksanadiu.com/rewrites/) |

| | |
|---|---|
| **2** | Upgrade nudges<br>in 17 months [S][<sup>3</sup>](https://claudeai.oksanadiu.com/rewrites/) |
| **11** | Weeks of silence<br>Nov 21 → Feb 6 [S][<sup>3</sup>](https://claudeai.oksanadiu.com/rewrites/) |
| **5** | Sender addresses<br>3 sender names [S][<sup>3</sup>](https://claudeai.oksanadiu.com/rewrites/) |

**Insight 2:** The paid-user program is strong: credits, limit resets, model unlocks. The free → paid path is thin, and none of it uses what the product already knows about the user.

## 02 Value leaks

*Where the message hides the value*

### The limit moment

| | |
|---|---|
| **3.6K** | Upvotes<br>"Hit your Claude session limit?" |
| **189** | Comments<br>same thread, Jun 2026 [S][<sup>4</sup>](https://old.reddit.com/r/ClaudeAI/comments/1ubj3fw/) |
| **1.8K** | Upvotes<br>refugee thread, Mar 2026 [S][<sup>6</sup>](https://old.reddit.com/r/ClaudeAI/comments/1rxle6k/) |

**What users do at the wall**
- the "hack" users share is a summary prompt "so that ChatGPT can understand it": context leaves Claude at the exact moment the user wants to keep working[<sup>4</sup>](https://old.reddit.com/r/ClaudeAI/comments/1ubj3fw/)
- switchers "have ZERO knowledge about 'tokens'"; "Max at $100 is ... an $80 cliff with nothing in between"[<sup>6</sup>](https://old.reddit.com/r/ClaudeAI/comments/1rxle6k/)
- replies to both threads: "/handoff", "Keeping chats go on and on is self destructive to your tokens"[<sup>4</sup>](https://old.reddit.com/r/ClaudeAI/comments/1ubj3fw/)

**Insight 3:** The limit message is the most-read message in the app and it carries the least: a time, no choice, no reason. The user fills the gap by hand, and part of them do it in a competitor's window.

Value leak: free at the limit = low-hanging fruit; paid at the limit = Max, credits or a fresh chat, depending on the pattern. Today the message treats all of them the same.

### Long threads, claimable value, capability discovery

**Long threads burn the limit unseen**<br>
No long-conversation banner exists in the help center list. Paid plans with code execution get automatic summarization[<sup>1</sup>](https://support.claude.com/en/articles/12466728-understanding-claude-error-messages). Heavy users keep one mega-thread for weeks and read the decay as "Claude got dumber".

**Value you have to go claim**<br>
Credits and limit resets live in Settings → Usage[<sup>2</sup>](https://support.claude.com/en/articles/12429409-extra-usage-for-paid-claude-plans). Emails send the user there before a deadline, with no reminder before it expires[<sup>3</sup>](https://claudeai.oksanadiu.com/rewrites/).

**Capability discovery happens on Reddit**<br>
"Stop treating Claude like a chatbot ... Projects are King" is the advice a new Pro user gets from the community[<sup>5</sup>](https://old.reddit.com/r/ClaudeAI/comments/1vjf7qc/). The welcome screen, the one surface every user sees, holds a greeting, the input and a few chips[<sup>8</sup>](https://docs.google.com/document/d/1d58R5ILLoQsU-iQnDOFtU6sPTp45bfiJ1Sl-C8qcTyE).

**Two prices for one decision**<br>
The limit email says "Max starts at $100/month"; the plans page in Brazil says R$550[<sup>3</sup>](https://claudeai.oksanadiu.com/rewrites/). A paying user on Max sees "downgrade to pro" as the loudest button[<sup>3</sup>](https://claudeai.oksanadiu.com/rewrites/).

## 03 Space rules

*Who gets the space, when, how much*

### Every send spends attention

1. **One slot, one job**<br>a surface shows one message at a time; max 1 promotional card per screen
2. **First 40 characters**<br>amount, deadline or the user's own pattern in the first 40 characters; one button
3. **The user's own hour**<br>cards and sends timed to the cluster's own hour and season
4. **Caps per segment**<br>frequency caps per segment; the user can hide the welcome row
5. **Never quote a chat**<br>cards never quote a past chat; no content, topics, sensitive categories, inferred age or health
6. **Holdout on every flow**<br>10% of users see today's screen; one global holdout measures the whole program

Rules from my strategy v2, sections 2, 7 and 9[<sup>8</sup>](https://docs.google.com/document/d/1d58R5ILLoQsU-iQnDOFtU6sPTp45bfiJ1Sl-C8qcTyE). Signals used inside the product only: declared jobs, behaviour events, and coarse in-product labels after privacy and legal sign-off.

### Surface map: what goes where

| Surface | Moment | What it shows | Metric |
|---|---|---|---|
| Welcome screen | every session | cluster cards by job and hour | active days / week |
| Usage meter in chat | ~70% of a limit, in a long thread | "this thread is long, so each message costs more. Continue in a fresh chat with a summary?" one tap | messages / week in the 14 days after the first limit hit |
| Limit wall | at the limit | three honest choices: wait (reset time), extra usage, upgrade (local price, their own pattern) | paid conversion; 60-day retention by upgrade trigger |
| Sidebar / project list | return after a gap | "pick up [project]" at the top | return within 14 days |
| Settings → usage | credit or reset granted | one-tap claim, expiry date shown | claim rate, 60-day retention |
| Plans page | paying user visits | their usage this month first; annual Max; downgrade as a link | 30-day downgrade rate |
| After a good session | long task finished + 👍 | guest pass to share | referral sign-ups |
| Push | time-bound value only | credit expiring, reset available, project waiting | opens to session within 24h |
| Email | follow-up and digest | one action per email, deep-linked | clicks to session, lift vs holdout |

Source: my strategy v2, section 8[<sup>8</sup>](https://docs.google.com/document/d/1d58R5ILLoQsU-iQnDOFtU6sPTp45bfiJ1Sl-C8qcTyE)

## 04 Improvements by surface

*Today vs proposed*

### Welcome screen: daily reference cards by cluster

| Cluster (tags) | Hour / moment | Card | Why (evidence) |
|---|---|---|---|
| everyday, evening | 5–7pm local | "what can I cook tonight?" with a fridge-photo button | [S] recipes 2.3x average at 6pm[<sup>7</sup>](https://www.anthropic.com/economic-index) |
| work, weekday morning | 9–11am | "draft replies to today's emails" → connect Gmail if not on | [S] business correspondence peaks 10–11am[<sup>7</sup>](https://www.anthropic.com/economic-index) |
| learning, coursework | evening, term weeks | "quiz me on what we covered yesterday" | [S] explanations 20% of coursework output[<sup>7</sup>](https://www.anthropic.com/economic-index) |
| analysis | Monday morning | "drop this week's spreadsheet, get the 3 changes that matter" | [S] analyses 6% of work output[<sup>7</sup>](https://www.anthropic.com/economic-index) |
| code, moving to Claude Code | any | "continue this in Claude Code" | keeps the account when the surface changes |
| new user, no tags yet | session 1–3 | "drop something you're working on" file target first; 4 job chips second | activation: brings own work |

**Insight 4:** The welcome screen is the only space every user sees every session. One row of cards under the input, picked by cluster and hour.

Measured on conversations started from cards, use cases at day 30, active days per week, W4 retention vs holdout.

Source: my strategy v2, section 7[<sup>8</sup>](https://docs.google.com/document/d/1d58R5ILLoQsU-iQnDOFtU6sPTp45bfiJ1Sl-C8qcTyE)

### The limit moment, today vs proposed

| | Today | Proposed | Primary metric |
|---|---|---|---|
| ~70% in a long thread | no message | "this thread is long, so each message costs more. Continue in a fresh chat with a summary?" one tap | messages / week 14 days after the first hit |
| Approaching the limit | "Approaching weekly limit"; "You've used X% of your weekly limit" | the same meter, plus which model burns less and what a token is, in one line, for switchers | share of limit-hit users active next day |
| At the wall, free | "5-hour limit reached - resets [time]" | wait (reset time), extra usage, upgrade in local price with the user's own pattern: "You hit the limit 3 times this week. See your price." | 14-day paid conversion |
| At the wall, paid | "Now using credits ..." or the reset time | Max vs credits by usage pattern; reset as a positive cue: "your week resets tomorrow, X% left" | upgrade or credit rate; 60-day retention |
| Credit or reset granted | email: go to settings → usage | one-tap claim in the app, expiry date shown, reminder 3 days before expiry if unclaimed | claim rate, 60-day paid retention |

Proposed copy from the rewrites page and strategy v2[<sup>3</sup>](https://claudeai.oksanadiu.com/rewrites/)[<sup>8</sup>](https://docs.google.com/document/d/1d58R5ILLoQsU-iQnDOFtU6sPTp45bfiJ1Sl-C8qcTyE); ideas from the Reddit research[<sup>4</sup>](https://old.reddit.com/r/ClaudeAI/comments/1ubj3fw/)[<sup>6</sup>](https://old.reddit.com/r/ClaudeAI/comments/1rxle6k/).

## 05 Measurement

*Holdouts and incrementality*

### Experiment engine for in-app messages

| Element | Design |
|---|---|
| Global holdout | H₁, placeholder 7% (range 5–10%). Gets product only, no lifecycle messages. Rotated every H₂ (90) days, randomized, so no user stays unserved for long |
| Program lift | program lift = (revenue per user, treated) − (revenue per user, holdout); program value = lift × treated users |
| Split per test | 50 / 50 until the planned sample, then 90 / 10 to the winner. Lift is read vs control and vs the holdout |
| Guardrails | unsubscribes, refunds and downgrades within 30 days, compute cost per user |
| Sample size | n per arm = 7.849 × [p₁(1−p₁) + p₂(1−p₂)] ÷ (p₂ − p₁)², at 95% confidence, 80% power, two-sided |
| Duration | each test runs until it reaches its planned sample size. A sequential test lets it stop early once the result is clear, but it runs at least one full week so weekday and weekend users are both in |
| Layers | a user can be in one test per layer at a time; tests per month per layer = eligible users per month ÷ (arms × n per arm) |
| Readout | weekly: lift vs control and vs holdout, per layer. Stop rules agreed before launch |

**Note:** System messages (limit reached, length limit, capacity) can't be switched off. For them the control is today's wording, and the holdout keeps today's screen.

Optional messages (cards, credit reminders, upgrade prompts) get a true no-message holdout.

Source: Handbook section 14[<sup>9</sup>](https://docs.google.com/document/d/17fwJfVOkVOVBGzJJ9FZQAx1HGnnnFqPFIbJ2QSNJKA4)

### What an in-app message should actually do

| | | | | |
|---|---|---|---|---|
| **Goal** | incremental retention and revenue, net of offer cost | | | |
| **Outcome** | W4 / W8 active | 60-day paid retention | 14-day paid conversion | 30-day downgrade rate |
| **Action** | chat started from card | fresh chat taken | credit claimed | upgrade / extra usage |
| **Reach** | eligible users | shown | seen (in view) | clicked |
| **Guardrails** | hide / dismiss rate | refunds, downgrades | compute cost per user | opt-outs |

A message is judged on the outcome row vs holdout. Clicks alone never decide a test: a card whose clicks go up while W4 stays flat is killed.

## 06 Tests and plan

*In-app backlog and checkpoints*

### In-app tests from the backlog: the welcome screen first, then the limit moment

| # | Test | Segment | Primary metric | Kill if | ICE |
|---|---|---|---|---|---|
| 1 | Welcome window: cards by job and hour, with the email flow | Free, New | week-2 activation, W4 retention | card clicks up, W4 flat vs holdout | 270 |
| 5 | Limit moment: personal and local | Free, At limit | 14-day paid conversion | no lift vs current message | 560 |
| 6 | Limit offer: in the session vs 1 hour later | Free, At limit | 14-day paid conversion | no gap between arms | 336 |
| 7 | Pro trial week vs direct upgrade | Free, At limit | paid at day 30, net of trial cost | no gain net of trial cost | 240 |
| 8 | At the cap: upgrade, extra usage, or wait | Pro, At cap | monthly upgrade rate, extra usage bought | revenue per user ≤ control | 441 |
| 9 | What you're not using | Pro, Underusing | 60-day retention | clicks up, retention flat | 432 |
| 11 | Downgrade save on the plans page | Max, Underusing | 30-day downgrade rate | no change in downgrades | 392 |
| 12 | Max vs credits, by usage pattern | Pro, At cap | revenue per user, 60-day retention | no gap between arms | 378 |
| 19 | Upgrade prompt: in-app vs email | Free, Habit | 30-day paid conversion | no gap between arms | 294 |
| big bet | Fresh chat with summary at ~70% | free + paid at the limit | messages / week 14 days after first hit | just-hit users match near-miss users within 7 days | – |

\# from the backlog of 35: the welcome window and its email flows first, then the limit moment, then the rest by ICE (impact × confidence × ease, judgment)[<sup>9</sup>](https://docs.google.com/document/d/17fwJfVOkVOVBGzJJ9FZQAx1HGnnnFqPFIbJ2QSNJKA4); big bets from strategy v2[<sup>8</sup>](https://docs.google.com/document/d/1d58R5ILLoQsU-iQnDOFtU6sPTp45bfiJ1Sl-C8qcTyE). Sample size and weeks per test are set at CP3 from measured base rates.

## In-app notifications: TLDR

1. The app already talks to users at the moments that matter most: the limit, the credit, the plans page. Today those messages give a state and a clock, and the value of the plan stays unseen.
2. Space rules first: one slot, one job, the user's own pattern in the first 40 characters, one button, a holdout on every flow. Then the welcome screen with its email flows, and after it the limit moment: the two surfaces with the most reach.
3. Every message is judged on incremental retention and revenue vs holdout. System messages test against today's wording; optional messages test against no message.

## Next steps

*Suggested sequence*

1. **CP1, day 5**: map every in-app message: trigger, copy, owner, events; privacy sign-off for in-product labels
2. **CP2, day 15**: event spec agreed: limit_hit, suggestion_shown / clicked, credit_granted / claimed / expired, upgrade_started with trigger
3. **CP4, day 25**: holdout live; daily dashboard per surface; sample sizes reachable
4. **CP5, day 30**: welcome-page cards with their email flows, then the limit moment, live with kill signals; in-app roadmap v1

Checkpoints from the 45-day plan[<sup>8</sup>](https://docs.google.com/document/d/1d58R5ILLoQsU-iQnDOFtU6sPTp45bfiJ1Sl-C8qcTyE)[<sup>10</sup>](https://claudeai.oksanadiu.com/).

## Sources

1. [Claude Help Center: Understanding Claude error messages](https://support.claude.com/en/articles/12466728-understanding-claude-error-messages), updated Oct 30, 2026
2. [Claude Help Center: Extra usage for paid Claude plans (usage credits)](https://support.claude.com/en/articles/12429409-extra-usage-for-paid-claude-plans), 2026
3. [Oksana Diu: claude.ai inbox and journey audit, own account Jul 2025 to Dec 2026](https://claudeai.oksanadiu.com/rewrites/), Dec 2026
4. [r/ClaudeAI: "Hit your Claude session limit?"](https://old.reddit.com/r/ClaudeAI/comments/1ubj3fw/), Jun 21, 2026
5. [r/ClaudeAI: "Just got Claude Pro and I'm genuinely blown away. What should I know?"](https://old.reddit.com/r/ClaudeAI/comments/1vjf7qc/), Aug 9, 2026
6. [r/ClaudeAI: "Dear Anthropic: the ChatGPT refugees are here"](https://old.reddit.com/r/ClaudeAI/comments/1rxle6k/), Mar 19, 2026
7. [Anthropic Economic Index, June 2026 report](https://www.anthropic.com/economic-index)
8. [Oksana Diu: Claude.ai Lifecycle Marketing Strategy v2](https://docs.google.com/document/d/1d58R5ILLoQsU-iQnDOFtU6sPTp45bfiJ1Sl-C8qcTyE), Dec 9, 2026
9. [Claude.ai x Oksana CRM Handbook, section 14](https://docs.google.com/document/d/17fwJfVOkVOVBGzJJ9FZQAx1HGnnnFqPFIbJ2QSNJKA4), Dec 10, 2026
10. [claudeai.oksanadiu.com, experiments page](https://claudeai.oksanadiu.com/), Dec 2026
