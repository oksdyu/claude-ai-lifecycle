# Rollout: the limit moment

Concept by Oksana

## Flag

- name: `limit_moment` (proposal)
- controls: the meter, the wall variants, the push, email and reset reminder flows
- kill switch: off returns today's limit message and stops the new sends at once
- owner: web engineering on call for the stage, lifecycle operations for the sends; PM decides each gate

## Stages

Today's message stays on for H% of entering accounts through every stage, so each stage reads against it.

| Stage | Who gets the new moment | How long | Move on when |
|---|---|---|---|
| 0 | staff accounts | T₀ days | the meter shows at 70% in long threads only; the summary carries over; each wall variant renders with the local price; credits turn on with a cap; every event fires once in both arms; no upsell in a protected chat; screen reader and keyboard pass |
| 1 | S₁% of entering accounts | T₁ days | events reconcile with billing; protected-chat upsells stay at zero; push and email suppress after an upgrade; sample ratio check passes |
| 2 | S₂% of entering accounts | until each arm reaches N, then 14 days (or Y, if longer) | the decision rules in [experiment.md](experiment.md) |
| 3 | all entering accounts, except the control | T₂ weeks | free → paid holds against the control |
| 4 | control released | | readout signed off |

## Launch checklist

- [ ] D1 to D8 decided
- [ ] share of limit used and long-thread flag available at render time (gap 2)
- [ ] summary step built and its compute cost known (gap 3)
- [ ] one price source for the wall, the email and the plans page, per market (gap 4)
- [ ] one-tap usage credits with a cap (gap 5)
- [ ] protected-chat check live at render time (gap 6)
- [ ] CASH flows for push, email and reset reminder, with suppression (gap 7)
- [ ] legal sign-off on naming the kind of work in push and email, or the count-only copy (gap 14)
- [ ] copy approved in every launch language (6.6)
- [ ] events QA passed in both arms ([instrumentation.md](instrumentation.md))
- [ ] dashboard connected, analyst named (5.4)
- [ ] N, H, S₁, S₂, T₀ to T₂ and Y written in this file
- [ ] support team briefed: the fresh chat, how usage credits bill and how to set the cap, the reset reminder
- [ ] kill switch tested in staging
