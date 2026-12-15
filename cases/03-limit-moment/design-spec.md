# Design spec: the limit moment

Concept by Oksana. Desktop web drawn; other platforms open (README gap 7)

Prototype: [canvas, row "Case 3"](https://claude.ai/artifact/68iDgQix7Pi4ukfyupXDx9). On 3.2, the switches at the bottom ("free", "Pro at its cap", "care rule") show each wall.

## The meter

A card above the input, inside the chat column.

| Part | Spec |
|---|---|
| bar | thin bar, accent fill at the share used; the share as text on the right ("70% of this session's limit") |
| line | one sentence: the thread uses more of the limit, and the reset time |
| button | one, "Got it" |
| after "Got it" | the card goes and doesn't return in this thread |

No new chat and no summary: Claude already summarizes earlier messages when a chat gets long[^summary].

## The wall

Replaces the input when the limit is reached. One heading line, one sub line, then one row per choice: icon, title, one line of detail, button. The upgrade row has the primary button; the others are secondary.

| Variant | Choices |
|---|---|
| free | Pro: at least 5× the usage of Free[^pricing], price in the user's currency (monthly and yearly); wait until the reset time |
| Pro at its cap | wait (Remind me); keep going with usage credits, billed at API rates up to the monthly cap the user sets[^credits]; Max: 5× the usage of Pro[^pricing], price in the user's currency |
| Max at its cap (D5) | as Pro, with Ultra as the upgrade |
| care rule | heading and reset time; wait (Remind me) only |

After a choice, the wall is replaced by a one-line confirmation in green.

## Flows

| Step | Screen |
|---|---|
| long chat at 70%: a heads-up | ![](screens/01a-long-chat-meter.png) |
| free wall | ![](screens/02a-free-wall.png) |
| free, "Wait until 6 pm" | ![](screens/02b-free-wait.png) |
| free, "See Pro, local price" | ![](screens/02c-free-upgrade.png) |
| Pro at its cap | ![](screens/02d-pro-cap-wall.png) |
| Pro, usage credits on | ![](screens/02e-pro-credits-on.png) |
| care rule | ![](screens/02f-care-rule-wall.png) |
| push and email with the limit forecast, hits on weekday afternoons, next to today's email | ![](screens/03-push-and-email.png) |
| the same for hits in the evenings | ![](screens/03b-push-and-email-evenings.png) |

## States

| State | What shows |
|---|---|
| short thread, any share | nothing |
| long thread, 70% reached, meter not yet shown in this thread | meter |
| meter dismissed | nothing for this thread |
| limit reached | the wall variant for the plan, or the care-rule wall |
| reminder set | confirmation line; push or email at the reset time |
| 3rd hit in 7 days, no upgrade | push on mobile users, email the same day |

Keyboard: the meter and the wall are groups with labels; Tab reaches the primary button first. Screen readers announce the share used and each confirmation (role status). No motion beyond a 150 ms fade.

## Copy deck

Source: "strategy" means the line comes from the handbook or the rewrites page and stays as written, except grammar fixes listed here. "Draft" lines need copy review (6.6).

| Where | Copy | Source |
|---|---|---|
| meter | This thread is long, so each message uses more of your limit. It resets at 6 pm. | draft, from strategy section 7 row 3 (the fresh-chat offer dropped) |
| meter button | Got it | draft |
| meter share | 70% of this session's limit | draft |
| free wall heading | You hit the limit 3 times this week. | strategy, rewrite #9, without "mostly on research chats" |
| free wall sub line | Pro gives you more room. It resets at 6 pm either way. | strategy, rewrite #9 ("Pro gives you more room."); second sentence draft |
| free wall buttons | See Pro, local price / Wait until 6 pm | strategy, rewrite #9 (the middle dot changed to a comma) |
| Pro wall heading | You hit your limit 3 times this week. | draft, from rewrite #9 |
| Pro wall sub line | Three ways on from here. Your limit resets at 6 pm. | draft |
| Pro wall rows | Wait until 6 pm, We'll let you know when it resets. / Keep going with usage credits, Billed at API rates, up to the monthly cap you set. / Max: 5× the usage of Pro, $100 a month | draft |
| care-rule wall | You've reached this session's limit. It resets at 6 pm. | draft |
| confirmations | We'll let you know at 6 pm, when your limit resets. / Checkout opens with Pro. / Usage credits are on. You can keep going. | draft |
| push, 3rd hit | You hit the limit 3 times this week / At this pace, you hit it again Friday around 3 pm. Pro gives you more room. | title: strategy, rewrite #9; body: draft |
| email, 3rd hit | subject: 3 limit hits this week. here's what pro changes for you / forecast: You hit the limit on Monday, Wednesday and Thursday afternoons. At this pace, you hit it again Friday around 3 pm. / week strip: each hit as a dot, the forecast as a dashed dot / body: priced in your currency. yearly saves 17% / button: see pro | subject, body line and button: strategy, rewrite #9 (button as in handbook section 8 row 9); forecast and strip: draft |
| email, evening variant | You hit the limit on Tuesday, Thursday and Saturday evenings. At this pace, you hit it again Sunday around 8 pm. | draft |
| reset reminder push | Your limit has reset / Pick up where you left off. Sent at the reset time, or at 9 am when the reset falls in quiet hours | draft |

No copy here uses anything from the user's chats: no topics, chat titles or kinds of work. The meter, the wall, push and email use counts, weekdays and times only.

[^pricing]: Pro at least 5× the usage of Free; Max 5× the usage of Pro; Pro $20 a month or $17 a month billed yearly, Max from $100 a month, https://claude.com/pricing
[^credits]: https://support.claude.com/en/articles/12429409
[^summary]: Claude summarizes earlier messages when a chat gets long, in the same chat, https://support.claude.com/en/articles/8606394
