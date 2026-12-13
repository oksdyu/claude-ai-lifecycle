# PRD: welcome nudge

concept by Oksana · draft for review

## Problem

Free → paid is the largest gap in the funnel. A new free user sees a greeting and an empty input, and the list of what Claude can do keeps growing. Many leave before they get one useful result. Value leaks where the customer doesn't see value.

## Goal

More new free users get a useful first answer in their first session, come back, and upgrade.

- Decides the test: free → paid by day 30, nudge vs holdout
- Also watched: active in week 4, active 3+ days in week 1, 2+ use cases by day 30, answer in session 1
- Guardrail: email unsubscribes

## Not in scope

- a survey or onboarding questions before the first chat
- starter skills or slash commands
- reminders or cards after the first session
- existing users, Pro, Max, Team and Enterprise accounts
- changes to the model's answers

## Who sees it

New free accounts, from sign-up, in the nudge arm, on desktop web in the first test (D4). Not shown to users in the global holdout (D6).

## Requirements

| # | Requirement | Acceptance criteria |
|---|---|---|
| R1 | The welcome page shows five chips under the input: Plan the day, Work, Create, Explore, Learn (D1) | chips render on first paint with no layout shift; hidden for every user outside the nudge arm |
| R2 | A chip puts its prompt in the input, selected | text appears selected; typing replaces it; the chip shows as pressed; nothing is sent |
| R3 | A chip never overwrites what the user typed | if the input holds the user's own text, the chip asks before replacing it, or does nothing (design to choose) |
| R4 | The user sends the prompt with the normal send button or Enter | the message is a normal message: same model, same limits, same history |
| R5 | The first answer ends with up to 3 follow-up chips (D2) | tapping one puts its text in the reply box, selected, without sending |
| R6 | Chips show until the user's first sent message, then never again on that account | checked across devices for the same account |
| R7 | Day 2, if the user started no chat on day 1: one push (where allowed) and one email with the same five chips (D3) | see [messaging.md](messaging.md) |
| R8 | Each link in the push and email opens claude.ai with that chip's prompt in the input, selected | the prompt is never sent by the link itself; the user presses send |
| R9 | Every step is logged | events in [instrumentation.md](instrumentation.md); the holdout logs exposure too |
| R10 | The feature sits behind a flag with a kill switch | turning the flag off hides chips at once and stops day-2 messages that haven't sent |

## Dependencies

- experimentation platform: account-level assignment, sticky across devices
- the lifecycle messaging tool for the day-2 push and email
- a URL parameter that prefills the input (confirm or build)
- the warehouse tables named in [dashboard/welcome-nudge-cohorts.sql](dashboard/welcome-nudge-cohorts.sql)

## Risks

| Risk | What I'd do |
|---|---|
| Chips raise clicks but not return visits | stop rule: chip clicks up, week-4 activity flat vs holdout |
| Extra first messages cost free-tier capacity | size the cost at 6.5 before launch |
| A link that prefills text could be abused to plant prompts | links never send; prefill only from our own message templates, with a fixed list of prompts |
| Prompts read badly in some languages | launch in the languages with approved copy only |

## Open questions

D1 to D6 in the [README](README.md#decisions-needed).
