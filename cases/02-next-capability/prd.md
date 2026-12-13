# PRD: next capability by collaboration style

Concept by Oksana. Draft for review

## Problem

Most users touch a small part of Claude: projects, memory, connectors, artifacts, research, Claude Code, Cowork. A user who hands tasks over gets the most from features that run without them. A user who works a draft through gets the most from features that keep context. A user who is learning gets the most from features that teach. A single order of tips offers each of them the same thing first, and part of it doesn't fit how they work.

## Goal

More users find the one capability that fits how they work, use it again, and are still active in week 4.

- Decides the test: active in week 4, card by style vs fixed order (D4)
- Also watched: tried a new capability by day 14, used it again in weeks 3 to 4, free → paid by day 30, card clicks
- Guardrails: card dismissals; cards shown in protected chats (must be zero)

## Not in scope

- the first session, which case 1 owns
- more than one card per user in 30 days
- email or push for this case
- Team and Enterprise accounts
- changes to the model's answers

## Who sees it

An account is eligible the first time all of these hold (D5):

| Rule | Value |
|---|---|
| labelled chats | 3+ chats in the last 14 days with an interaction-mode label |
| one style | 60%+ of those chats in one style: delegator (directive, feedback loop), collaborator (task iteration, validation), learner (learning) |
| not yet used | the account has never used the capability its style maps to |
| not new | not in the account's first session |
| plan | Free, Pro or Max (D3 covers free delegators) |
| not held out | not in the global holdout (5.1) |

Style is frozen at assignment, so a user stays in one style row for the readout.

## Requirements

| # | Requirement | Acceptance criteria |
|---|---|---|
| R1 | One card shows under an answer in a chat whose own label matches the user's style | the card renders after the answer finishes streaming; never mid-stream; never on a chat with a different label |
| R2 | The card offers the capability for the user's style (by-style arm) or the first capability of the fixed order (fixed-order arm, D2) | the mapping style → capability → copy lives in config |
| R3 | Delegator: "Schedule it" opens the scheduled-task dialog with the chat's last request as the instructions, every week on that weekday, 9:00 local, result in Claude and by email | every field is editable; nothing is scheduled until the user confirms |
| R4 | Free delegator: the dialog says scheduled tasks come with Pro, and the button reads "Upgrade and schedule" (D3) | after checkout the task is created with the same fields; if checkout is abandoned, nothing is created |
| R5 | Collaborator: "Create project" opens the new-project dialog with a name from the chat, this chat and its files moving in, and up to 3 instructions Claude will remember for the project, drawn from the user's edit requests | every item is editable or removable; nothing is created until the user confirms |
| R6 | Learner: "Turn on Learning" switches this chat to Learning, and Claude's next turn asks the user a question | one click, no dialog; the chat header shows Learning; the user can turn it off |
| R7 | "Not now" or × hides the card and no capability card shows for 30 days (D6) | checked across devices for the same account |
| R8 | One card per account per 30 days, in any arm | a second eligible chat in that window shows nothing |
| R9 | No card in a chat matched to emotional support or companionship | checked at render; logged as protected if it would have shown |
| R10 | Every step is logged | events in [instrumentation.md](instrumentation.md); the no-card arm logs exposure too |
| R11 | Behind a flag with a kill switch | flag off hides every card at once |

## Dependencies

- an interaction-mode label per conversation, available to the client at render time (gap 2)
- the protected-chat signal at render time (gap 4)
- experimentation platform: account-level assignment at eligibility, sticky across devices
- scheduled tasks, projects and Learning as they ship today; the checkout entry point for R4
- the warehouse tables named in [dashboard/next-capability-cohorts.sql](dashboard/next-capability-cohorts.sql)
