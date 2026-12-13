# Instrumentation: welcome nudge

concept by Oksana · event names are proposals; map them to the existing event schema

## Assignment

| Table | Field | Value |
|---|---|---|
| experiment_assignments | experiment | `welcome_nudge` |
| | arm | `nudge` or `holdout` |
| | user_id, assigned_at | at sign-up, account level, sticky across devices |

## Events

| Event | Fires when | Properties | Arms |
|---|---|---|---|
| `welcome_nudge_eligible` | the welcome page first renders for an eligible new free account | arm, platform, ui_language | both (exposure; the holdout logs it without seeing chips) |
| `welcome_nudge_shown` | chips render | chip_set_version, platform | nudge |
| `welcome_nudge_clicked` | a chip is tapped | chip_id, position | nudge |
| `welcome_nudge_sent` | a message is sent whose text came from a chip | chip_id, edited (true if the text changed before send) | nudge |
| `followup_chip_clicked` | a follow-up chip under the first answer is tapped | chip_id, followup_position | nudge |
| `welcome_nudge_prefill_opened` | claude.ai opens from a push or email link with a prompt prefilled | chip_id, channel (push, email) | nudge |

Existing events the readout also uses: `message_sent`, `answer_rendered`, subscription start, message delivered and unsubscribed (email and push).

Rules:

- no prompt text or answer text in any event; chip ids only
- `edited` compares the sent text with the chip's prompt; no diff is stored
- the holdout must log `welcome_nudge_eligible`, so both arms are counted from the same moment

## Readout table

One row per sign-up week and arm. Built by [dashboard/welcome-nudge-cohorts.sql](dashboard/welcome-nudge-cohorts.sql).

| Column | Meaning |
|---|---|
| cohort_week | Monday of the sign-up week, YYYY-MM-DD |
| arm | nudge or holdout |
| new_users | eligible new free accounts |
| first_answer_s1 | got an answer in the first 30 minutes after sign-up |
| chip_click, chip_sent, sent_as_is | clicked a chip; sent its prompt; sent it unedited |
| followup_click | tapped a follow-up chip |
| nudge_mailed, deeplink_open | got the day-2 push or email; opened claude.ai from it |
| active3_w1 | sent messages on 3+ different days in days 1 to 7 |
| users_w4, active_w4 | accounts at least 28 days old; of those, sent a message in days 22 to 28 |
| users_d30, multi_use_d30, paid_d30 | accounts at least 30 days old; of those, 2+ use cases; started a paid plan |
| emailed, unsubscribed | got any email; unsubscribed |

All counts are users. Day-30 and week-4 counts stay 0 until the cohort is old enough.

## QA before stage 1

- each event fires once per action, in both arms where listed
- counts in the readout table match raw event counts for one test day
- arms split within 1 percentage point of the planned share (sample ratio check)
