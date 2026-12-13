# Design spec: welcome nudge

concept by Oksana · drawn for desktop web only; other platforms are still to design

Prototype: [canvas](https://claude.ai/artifact/68iDgQix7Pi4ukfyupXDx9). The prototype is a sketch inspired by the claude.ai layout. Spacing, type and colour follow the product's own design system when built.

## Screens

| # | Screen | Image |
|---|---|---|
| 1 | Today: greeting and input, nothing else | [01-today.png](screens/01-today.png) |
| 2a | Welcome nudge: five chips under the input | [02a-welcome.png](screens/02a-welcome.png) |
| 2b | Chip picked: prompt in the input, selected | [02b-prefilled.png](screens/02b-prefilled.png) |
| 2c | First answer with follow-up chips | [02c-answer.png](screens/02c-answer.png) |
| 3 | Day-2 push and email | [03-email.png](screens/03-email.png) |

## Behaviour

| Element | Behaviour |
|---|---|
| Chip row | one row under the input, centred, wraps on narrow widths; icon + label; shown until the first sent message |
| Chip, tap | prompt goes in the input with all its text selected; the chip shows as pressed; focus moves to the input |
| Chip, tap another | the new prompt replaces the old one; only one chip pressed at a time |
| Input holds the user's own text | the chip does not overwrite it (R3); design picks: confirm, or do nothing |
| Send | normal send; the chip row goes away with the welcome view |
| Follow-up chips | under the first answer, up to 3, each with ↗; tap puts the text in the reply box, selected |
| Link from push or email | opens a new chat with the prompt in the input, selected; no chip pressed; nothing sent |

## States to design

- loading: chips render with the page, no shimmer, no layout shift
- narrow widths: chips wrap to two rows; at phone width, a horizontal scroll row
- dark mode
- keyboard: chips are buttons in tab order after the input; Enter or Space picks; focus then goes to the input
- screen readers: chip label "Plan the day, fills the message box with a prompt"; pressed state announced
- languages: chips and prompts in the UI language; hide chips where no approved copy exists
- error: if the prompt can't load, hide the row; never show an empty chip

## Copy deck (draft, pending brand review at 6.6)

| Chip | Prompt put in the input | Follow-up chips |
|---|---|---|
| Plan the day | Plan my day: two calls, a report due at 5 pm, gym and groceries. | Move the gym to the morning · Add a 20-minute break · Make it a checklist |
| Work | Turn my notes into a short team update: QA done, launch moves to Friday, need design sign-off. | Make it shorter · Write it for Slack · Add the next steps |
| Create | Write a 4-line birthday poem for my mom. She loves her garden. | Make it funnier · Write a card message too · Turn it into a song |
| Explore | Explain how tides work, like I am 12. | Why are some tides bigger? · Draw it as a diagram · Quiz me on it |
| Learn | Quiz me on Spanish basics, one question at a time. | Give me a hint · Make it harder · Switch to French |

The prompts carry sample details so the first answer is useful as is. The user can edit them before sending. If D2 goes to model-written follow-ups, the third column is only an example.
