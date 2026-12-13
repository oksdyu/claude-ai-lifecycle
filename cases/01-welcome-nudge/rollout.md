# Rollout: welcome nudge

concept by Oksana

## Flag

- name: `welcome_nudge` (proposal)
- controls: chips on the welcome page, follow-up chips, day-2 push and email
- kill switch: off hides chips at once and cancels day-2 messages not yet sent
- owner: web engineering on call for the stage; PM decides each gate

## Stages

The holdout stays at H% of eligible sign-ups through every stage, so each stage reads against it.

| Stage | Who gets the nudge | How long | Move on when |
|---|---|---|---|
| 0 | staff accounts | T₀ days | every event fires once; every prompt renders and sends; email and push links open with the prompt prefilled; screen reader and keyboard pass |
| 1 | S₁% of eligible sign-ups | T₁ days | chip clicks above zero; error rate and unsubscribes flat vs holdout; sample ratio check passes |
| 2 | S₂% of eligible sign-ups | until each arm reaches N, then 30 days | the decision rules in [experiment.md](experiment.md) |
| 3 | all eligible sign-ups except the holdout | T₂ weeks | free → paid and week-4 activity hold vs the holdout |
| 4 | holdout released | | readout signed off |

After stage 3: test prompt copy one chip at a time inside the nudge arm.

## Launch checklist

- [ ] D1 to D6 decided
- [ ] copy approved in every launch language (6.6)
- [ ] legal review of push and email (6.7)
- [ ] events QA passed ([instrumentation.md](instrumentation.md))
- [ ] dashboard connected, analyst named (5.4)
- [ ] N, H, S₁, S₂, T₀ to T₂ written in this file
- [ ] cost of extra free messages signed off by finance (6.5)
- [ ] support team briefed: what the chips are, how to turn off emails
- [ ] kill switch tested in staging
