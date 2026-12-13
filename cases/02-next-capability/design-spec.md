# Design spec: next capability by collaboration style

Concept by Oksana. Desktop web drawn; other platforms open (README gap 7)

Prototype: [canvas, page "Case 2"](https://claude.ai/artifact/68iDgQix7Pi4ukfyupXDx9). The switch at the bottom, "demo arm: by style / fixed order", shows what the fixed-order arm sees.

## The card

One card under the answer, inside the answer column, after the answer finishes.

| Part | Spec |
|---|---|
| icon | 34 px tile, accent tint, the capability's icon (clock, folder, book) |
| title | one line, a question about this chat |
| body | one sentence on what changes for the user |
| buttons | primary with the action; secondary "Not now" |
| close | × top right, same effect as "Not now" |
| after the action | the card is replaced by a one-line confirmation in green |

Keyboard: the card is a group labelled "Suggestion"; Tab reaches the primary button first. Screen readers announce the confirmation (role status). No motion beyond a 150 ms fade.

## Flows

| Style | Card | Action | Result |
|---|---|---|---|
| delegator | ![](screens/01a-delegator-card.png) | ![](screens/01b-delegator-schedule.png) dialog "New scheduled task", instructions prefilled and highlighted, every week on Monday at 9:00, result in Claude and by email; free users see "Scheduled tasks come with Pro." and "Upgrade and schedule" | ![](screens/01c-delegator-done.png) "Scheduled" appears in the sidebar |
| collaborator | ![](screens/02a-collaborator-card.png) | ![](screens/02b-collaborator-project.png) dialog "New project": name, what moves in (this chat, its files), what Claude will remember for this project | ![](screens/02c-collaborator-done.png) the chat sits in the project; the header shows the project |
| learner | ![](screens/03a-learner-card.png) | no dialog | ![](screens/03b-learner-done.png) Learning badge in the header; Claude's next turn asks a question |
| fixed order (control) | ![](screens/04-fixed-order-card.png) | creates a project with this chat in it | "Project created with this chat in it." |

Collaborators see the same card in both arms when the fixed order starts with projects (D2).

## States

| State | What shows |
|---|---|
| eligible, chat label matches | card under the answer |
| eligible, chat label differs | nothing |
| dialog open | dialog over the chat; Cancel returns to the card |
| done | confirmation line; the card never returns |
| dismissed | nothing; no capability card for 30 days |
| protected chat | nothing |
| no-card arm | nothing; exposure is logged |

## Copy deck (draft, for brand and copy at 6.6)

| Where | Text |
|---|---|
| delegator card title | Run this every Monday? |
| delegator card body | Claude can check these pages on a schedule and send you what changed, even when you're away. |
| delegator button | Schedule it |
| schedule dialog title | New scheduled task |
| schedule dialog note, free | Scheduled tasks come with Pro. |
| schedule dialog button, free | Upgrade and schedule |
| delegator done | Scheduled: every Monday at 9:00. It's under Scheduled in the sidebar. |
| collaborator card title | Keep working on this in a project? |
| collaborator card body | Claude keeps the brief, your files and the edits you asked for, so next month's draft starts from here. |
| collaborator button | Create project |
| project dialog title | New project |
| project dialog memory label | Claude will remember for this project |
| collaborator done | Moved to Monthly newsletter. Claude will remember 3 things for this project. |
| learner card title | Want to learn this step by step? |
| learner card body | Turn on Learning: Claude asks you questions and checks your answers as you go. |
| learner button | Turn on Learning |
| learner done | Learning is on. You can turn it off any time. |
| fixed-order card title | Keep working on this in a project? |
| fixed-order card body | Claude keeps this chat, your files and your instructions together in one place. |
| fixed-order done | Project created with this chat in it. |
| secondary button, all | Not now |

The weekday in the delegator title follows the day the chat happened. The project name and the remembered instructions come from the chat; the model writes them, and the user can edit each one before creating.
