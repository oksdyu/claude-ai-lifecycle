# Instrumentation: the limit moment

Concept by Oksana. Event names are proposals; map them to the existing event schema (handbook section 6 already lists `limit_hit` and `upgrade_started` / `plan_changed`)

## Assignment

| Table | Field | Value |
|---|---|---|
| experiment_assignments | experiment | `limit_moment` |
| | arm | `new_moment` or `control` (today's limit message) |
| | plan_at_assignment | `free` or the paid plan |
| | session_id | the usage session in which the account reached 70% |
| | user_id, assigned_at | the first time during the test the account reaches 70% of a session's limit (prd.md, "Who enters"); account level, sticky across devices |

## Events

| Event | Fires when | Properties | Arms |
|---|---|---|---|
| `limit_meter_reached` | the account reaches 70% and 90% of a session's limit | pct (70 or 90), session_id, shown (true if the meter rendered), long_thread, protected_chat | both (the control logs it and shows nothing) |
| `fresh_chat_offer_tapped` | a meter button is pressed | choice (fresh, keep), session_id | new_moment |
| `fresh_chat_summary_sent` | the summary in the new chat is sent | edited (true if the user changed it) | new_moment |
| `limit_hit` | the session or weekly limit is reached | limit (5h, weekly), session_id, thread_length_bucket, plan | both |
| `limit_wall_shown` | the wall renders | variant (free, pro_cap, max_cap, care), protected_chat (true only by mistake for variants other than care) | new_moment; the control logs today's message as variant `today` |
| `limit_wall_choice` | a wall button is pressed | choice (upgrade, wait, credits), variant | both (the control logs its one button as upgrade) |
| `usage_credits_enabled` | credits turn on, from the wall or settings | source (wall, settings), cap_set | both |
| `plan_changed` | a plan starts or changes | from_plan, to_plan, trigger (limit_wall, plans_page, email, push, in_app) | both |
| `reset_reminder_sent` | the reminder goes out | channel (push, email) | new_moment |
| `limit_followup_sent` | the 3rd-hit push or email goes out | channel, hits_7d | both (today's email in the control) |

Existing events the readout also uses: `message_sent`.

Rules:

- no chat text, summaries or chat titles in any event; ids, counts and flags only
- in the new arm, `limit_wall_shown` with protected_chat = true and a variant other than care is a bug; the dashboard counts these walls and the count must stay at zero (the control keeps today's behaviour)
- the 70% and 90% moments fire in both arms, so entry and the near-miss group mean the same thing in each

## Cohort table

One row per entry week, arm and plan (free or paid), built by [dashboard/limit-moment-cohorts.sql](dashboard/limit-moment-cohorts.sql):

cohort_week, arm, plan, users, users_7d, active3_7d, hit_users_7d, hit_msgs_7d, near_users_7d, near_msgs_7d, users_y, msgs_wk_sum, msgs_wk_sumsq, free_14d, paid_14d, paid_y, moved_up_y, meter_shown, fresh_tap, wall_shown, pick_upgrade, pick_wait, pick_credits, protected_upsell. Counts are users, except the message sums and protected_upsell, which counts walls.
