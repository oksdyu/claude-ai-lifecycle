# Messaging: day-2 nudge

concept by Oksana · draft for lifecycle operations

## Today

Welcome email plus a 5-part drip over 11 days, one action and a prefilled prompt each.

## Change

| | Push | Email |
|---|---|---|
| Who | nudge arm, mobile app installed, push allowed | nudge arm, email allowed |
| Trigger | 24 h after sign-up, no chat started on day 1 | same |
| Send time | user's local time, T_send (to set; default the hour they signed up) | same |
| Suppress if | any chat started before send · account upgraded · in global holdout · unsubscribed | same |
| Frequency | replaces the drip email of that day (D3), so both arms get the same number of messages | same |
| Title / subject | Plan today in a minute | What do you want to do today? |
| Body | Tell Claude what's on, get the plan back. | Pick one. Claude opens with its prompt already typed. Five chips: Plan the day, Work, Create, Explore, Learn |
| Link | opens claude.ai, Plan the day prompt in the input | each chip opens claude.ai with its own prompt in the input |

The holdout keeps today's drip unchanged.

## Links

- format: claude.ai new chat + the existing prefill parameter (confirm with web engineering; add one if none exists) + `src=welcome_nudge&chip=<id>&channel=<push|email>`
- the link only fills the input; the user sends
- prompts come from the approved copy deck by chip id; the link carries the id, and the page looks up the text
- opening the link logs `welcome_nudge_prefill_opened`

## Review before send

- brand review of subject, title and body (6.6)
- legal: consent and unsubscribe per market (6.7)
- seed list test in each launch language: rendering, links, tracking
