# Rollout: next capability by collaboration style

Concept by Oksana

## Flag

- name: `next_capability` (proposal)
- controls: the card in both card arms, the prefilled dialogs, the style → capability config
- kill switch: off hides every card at once
- owner: web engineering on call for the stage; PM decides each gate

## Stages

The no-card arm stays at H% of eligible accounts through every stage, so each stage reads against it.

| Stage | Who gets a card | How long | Move on when |
|---|---|---|---|
| 0 | staff accounts | T₀ days | style tag sets on staff chats; each card shows under the right answer; dialogs prefill; every event fires once; no card in a protected chat; screen reader and keyboard pass |
| 1 | S₁% of eligible accounts, split evenly between by style and fixed order | T₁ days | clicks above zero; cards in protected chats stay at zero; sample ratio check passes |
| 2 | S₂% of eligible accounts | until each arm reaches N, then 28 days | the decision rules in [experiment.md](experiment.md) |
| 3 | all eligible accounts by style, except the no-card arm | T₂ weeks | week-4 activity holds against no card |
| 4 | no-card arm released | | readout signed off |

## Launch checklist

- [ ] D1 to D8 decided
- [ ] interaction-mode label checked on a labelled sample (gap 2)
- [ ] privacy review of using it for the UI, per market (gap 3)
- [ ] protected-chat check live at render time (gap 4)
- [ ] copy approved in every launch language (6.6)
- [ ] events QA passed ([instrumentation.md](instrumentation.md))
- [ ] dashboard connected, analyst named (5.4)
- [ ] N, H, S₁, S₂, T₀ to T₂ written in this file
- [ ] support team briefed: what the card is, how to turn off Learning, how scheduled tasks bill
- [ ] kill switch tested in staging
