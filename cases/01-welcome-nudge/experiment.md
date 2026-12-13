# Experiment: welcome nudge vs holdout

concept by Oksana · to agree with data science before launch (5.2, 5.3)

## Hypothesis

If a new free user can start from a ready prompt on the welcome page, more of them get a useful first answer, come back in week 4, and upgrade by day 30.

## Design

| | |
|---|---|
| Unit | account |
| Eligible | new free accounts from the test start date; desktop web (D4); not in the global holdout (D6) |
| Arms | nudge: chips, prefilled prompts, follow-up chips, day-2 push and email · holdout: today's welcome page and today's drip |
| Split | holdout H% of eligible sign-ups through every rollout stage; the rest of the traffic outside the nudge share is not in the test |
| Assignment | random at sign-up, sticky across devices |
| Exposure | `welcome_nudge_eligible`, logged in both arms |
| Analysis | intention to treat: every assigned account counts, whether or not it clicked a chip |

## Metrics

| Role | Metric | Formula |
|---|---|---|
| Decides | Free → paid by day 30 | paid_d30 ÷ users_d30 |
| Watched | Active in week 4 | active_w4 ÷ users_w4 |
| Watched | Active 3+ days in week 1 | active3_w1 ÷ new_users |
| Watched | 2+ use cases by day 30 | multi_use_d30 ÷ users_d30 |
| Watched | Answer in session 1 | first_answer_s1 ÷ new_users |
| Guardrail | Email unsubscribes | unsubscribed ÷ emailed |
| Explains (nudge only) | chip clicked, prompt sent, sent unedited, follow-up tapped, opened from the link | see [instrumentation.md](instrumentation.md) |

Lift = nudge − holdout, in percentage points, with a 95% interval: Δ ± 1.96 · √(p_T(1 − p_T) ÷ n_T + p_H(1 − p_H) ÷ n_H).

## Sample and length

- per arm: N = 16 · p(1 − p) ÷ δ², with p = the holdout's free → paid by day 30 and δ = the smallest lift worth shipping (80% power, 5% two-sided)
- p comes from the last full months of sign-ups at CP2; δ is set with finance at 6.5
- length: enters until each arm has N accounts, then 30 more days for the last cohort to reach day 30
- with an uneven split, the holdout is the limit: N holdout accounts at H% of traffic sets the time

## Decision rules (agreed before launch)

- ship: the free → paid interval sits above zero at N, and unsubscribes don't rise
- stop early: chip clicks go up but week-4 activity stays flat against the holdout once week-4 cohorts reach N
- stop at once: the sample ratio check fails, or errors rise in the nudge arm
- one read at N; weekly looks are for bugs and guardrails only

## Readout

[Dashboard](https://claude.ai/artifact/EZh9aEHnFVkmdRGpJ3jvQ2): lift on every metric with its interval, nudge-only metrics, cohorts by week. Readout in days 31 to 45 (7.5).
