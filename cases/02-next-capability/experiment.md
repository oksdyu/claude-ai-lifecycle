# Experiment: next capability by style vs fixed order vs no card

Concept by Oksana. To agree with data science before launch (5.2, 5.3)

## Hypothesis

If the one capability a user is offered fits how they work with Claude, more of them try it, use it again, and are still active in week 4, compared with the same card from one fixed order.

## Design

| | |
|---|---|
| Unit | account |
| Eligible | prd.md, "Who sees it"; desktop web (D8); not in the global holdout |
| Arms | by_style: the card for the user's style; fixed_order: the same card template with the first capability of the fixed order (D2); no_card: today's product |
| Split | by_style and fixed_order equal; no_card H% of eligible accounts through every stage |
| Assignment | random at first eligibility, sticky across devices; style frozen at that moment |
| Layers | independent of case 1's assignment; case 1 arm kept as a column (D7) |
| Exposure | `capability_card_eligible`, logged in all three arms |
| Analysis | intention to treat: every assigned account counts, whether or not the card showed or was clicked |

## Metrics

| Role | Metric | Formula |
|---|---|---|
| Decides | Active in week 4, by_style vs fixed_order | active_w4 ÷ users_w4 (sent a message in days 22 to 28 after eligibility) |
| Watched | Tried a new capability by day 14 | new_cap_d14 ÷ users |
| Watched | Used it again in weeks 3 to 4 | kept_w4 ÷ new_cap_d14 |
| Watched | Free → paid by day 30 | paid_d30 ÷ free_d30 (free at eligibility) |
| Explains | Card clicked | card_click ÷ card_shown |
| Guardrail | Card dismissed | card_dismiss ÷ card_shown |
| Guardrail | Cards shown in protected chats | count, must be 0 |
| Reference | Each card arm vs no card on active in week 4 | does a card help at all |

Read by style too. Collaborators see the same card in both card arms when the fixed order starts with projects, so their lift is an A/A check: far from zero means the split or the logging is broken.

## Sample and decision

- Planned sample per arm: N = 16 · p(1 − p) ÷ δ², where p = the fixed-order arm's week-4 active rate and δ = the smallest lift worth shipping, set before launch (6.5)
- Read once, at N, after every account in it has passed day 28
- Ship by style when the 95% interval on active in week 4 sits above zero and dismissals don't rise
- Stop when card clicks go up but week-4 activity stays flat against fixed order and against no card
- Sample ratio check across the three arms at every stage; a failed check pauses the readout
