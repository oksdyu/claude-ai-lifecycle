# PRD: the limit moment

Concept by Oksana. Draft for review

## Problem

Users who hit the limit are the ones Claude already works for. Three things go wrong around that moment today:

- long threads use up the limit faster, and nothing in the chat says so before the wall
- the wall offers one way forward, an upgrade, and the price the user sees can differ from the plans page in their market
- the follow-up email is generic and in dollars; the reset itself once sat inside a newsletter (handbook section 8, rows 2 and 9)

## Goal

More free users who hit the limit start paying, and users keep using Claude after the limit.

- Decides the test: free → paid within 14 days of entering (D1)
- Must not drop: messages per week in the Y days after entering (D2)
- Also watched: active 3+ of the 7 days after; Pro or Max moved up or turned on usage credits within Y days; 60-day retention by upgrade trigger, read after the test
- Rationing check: usage of just-hit users against near-miss users in the 7 days after
- Guardrails: upsells shown in protected chats (must be zero); push turned off and email unsubscribes per send

## Not in scope

- changes to the limits themselves or to plan prices
- trials and discounts (backlog tests 6 and 7 in handbook section 10)
- Team and Enterprise accounts
- the welcome window (case 1) and capability cards (case 2)

## Who enters

An account enters the test the first time, during the test, it reaches 70% of a session's limit (D3). Both arms log that moment; only the new arm sees the meter. Entering before the limit keeps the arms comparable, because the heads-up can change who goes on to hit the limit.

| Rule | Value |
|---|---|
| plan | Free, Pro or Max (Max sees Ultra as the upgrade, D5) |
| moment | first time at 70% of a session's limit during the test |
| not held out | not in the global holdout (5.1) |

Plan is frozen at entry, so a user stays in one plan row for the readout.

## Requirements

| # | Requirement | Acceptance criteria |
|---|---|---|
| R1 | At 70% of the session limit in a long thread (D3), a meter shows above the input: the share used, "This thread is long, so each message uses more of your limit. It resets at 6 pm." with the user's reset time, and one button, "Got it" | shows once per thread; never in a short thread; never mid-stream; never in a protected chat |
| R2 | "Got it" hides the meter for this thread | it doesn't come back in this thread |
| R3 | No new chat and no summary step: Claude already summarizes earlier messages when a chat gets long[^summary] | today's long-chat behaviour is unchanged in both arms |
| R4 | Free wall at the limit: the user's own pattern in one line, then two choices: Pro at the local price, and wait until the reset time (D4) | the price comes from the plans page source for the user's market and currency; the reset time is the user's local time |
| R5 | Pro or Max wall at the cap: wait (Remind me), usage credits (Turn on, with the spend cap), and the next plan at the local price (D5) | credits turn on in one tap after the user sets or confirms a monthly cap; nothing is charged before that |
| R6 | Care rule: in a chat matched to emotional support or companionship, the wall shows the reset time and Remind me only | checked at render; logged with protected_chat = true if an upsell would have shown |
| R7 | "Wait" or "Remind me" schedules one reset reminder: push on mobile users, email otherwise | sent at the reset time only; cancelled if the user is back in Claude before it |
| R8 | 3rd hit in 7 days: same-day push (mobile users only) and email from rewrite #9, if the user didn't upgrade in-app. Both say when the next block is likely, from the user's own hits this week (weekday and hour), so the user can plan around it | the forecast uses only limit hits and local time; no copy names a chat, a topic or a kind of work; suppressed for 7 days after an upgrade or a credits purchase; one of each per week at most |
| R9 | Every step is logged in both arms | events in [instrumentation.md](instrumentation.md); the control arm logs the 70% and 90% moments without showing anything |
| R10 | Behind a flag with a kill switch | flag off returns today's limit message at once |

## Dependencies

- share of the session limit used and a long-thread flag at render time (README gap 2)
- one price source per market and currency for the wall and the email (gap 3)
- one-tap usage credits with a spend cap (gap 4)
- the protected-chat signal at render time (gap 5)
- CASH flows for the push, the email and the reset reminder, with suppression (gap 6)
- experimentation platform: account-level assignment at entry, sticky across devices
- the warehouse tables named in [dashboard/limit-moment-cohorts.sql](dashboard/limit-moment-cohorts.sql)

[^summary]: Claude summarizes earlier messages when a chat gets long, in the same chat, https://support.claude.com/en/articles/8606394
