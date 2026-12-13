# Instrumentation: next capability by collaboration style

Concept by Oksana. Event names are proposals; map them to the existing event schema

## Assignment

| Table | Field | Value |
|---|---|---|
| experiment_assignments | experiment | `next_capability` |
| | arm | `by_style`, `fixed_order` or `no_card` |
| | style | `delegator`, `collaborator` or `learner`, frozen at assignment |
| | plan_at_assignment | `free` or the paid plan |
| | user_id, assigned_at | the first time the account is eligible (prd.md, "Who sees it"); account level, sticky across devices |

## Style tag

| Field | Where | Value |
|---|---|---|
| interaction_mode | per conversation, from the classifier (gap 2) | directive, feedback_loop, task_iteration, validation, learning, or none |
| mode_primary | user table (2.5) and signal table (4.6), daily | delegator, collaborator, learner, or none, by the D5 thresholds |

These are the modes the Economic Index publishes per task, so lifecycle tags use the same labels as Anthropic's own classifiers.

## Events

| Event | Fires when | Properties | Arms |
|---|---|---|---|
| `capability_card_eligible` | an eligible account finishes an answer in a chat whose label matches its style | arm, style, capability_that_would_show, platform | all three (exposure; the no-card arm logs it and sees nothing) |
| `capability_card_shown` | the card renders | arm, style, capability, protected_chat (true if the chat is matched to emotional support or companionship; R9 means this is never true) | by_style, fixed_order |
| `capability_card_clicked` | the primary button is pressed | capability | by_style, fixed_order |
| `capability_card_dismissed` | "Not now" or × | capability, control (not_now, close) | by_style, fixed_order |
| `capability_dialog_confirmed` | the schedule or project dialog is confirmed | capability, edited (true if any prefilled field changed), upgrade_started (delegator on free) | by_style, fixed_order |
| `capability_used` | a scheduled task runs or is created, a chat in a project gets a message, a chat in Learning gets a message | capability, first_use (true the first time for this account), source (card or elsewhere) | all three |

Existing events the readout also uses: `message_sent`, subscription start.

Rules:

- no chat text, instructions, project names or remembered items in any event; ids and flags only
- `capability_card_shown` with protected_chat = true is a bug; the dashboard counts these cards and the count must stay at zero
- `capability_used` fires for all arms, so first use can be compared with the no-card arm

## Cohort table

One row per eligibility week, arm and style, built by [dashboard/next-capability-cohorts.sql](dashboard/next-capability-cohorts.sql):

cohort_week, arm, style, users, card_shown, card_click, card_dismiss, new_cap_d14, kept_w4, users_w4, active_w4, free_d30, paid_d30, protected_shown. All counts are users, except protected_shown, which counts cards.
