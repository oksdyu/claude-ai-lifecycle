# Experiment: the new limit moment vs today's limit message

Concept by Oksana. To agree with data science before launch (5.2, 5.3)

## Hypothesis

If users see that a long thread costs more and get a fresh chat before the limit, and then honest choices at the limit priced in their own currency, more free users start paying within 14 days and users keep their usage after the limit.

## Design

| | |
|---|---|
| Unit | account |
| Entry | first time during the test at 70% of a session's limit (D3); desktop web for in-app (D8); not in the global holdout |
| Arms | new_moment: meter, wall variants, push and email from rewrite #9, reset reminder; control: today's limit message and today's emails (D6) |
| Split | control stays at H% of entering accounts through every stage |
| Assignment | random at entry, sticky across devices; plan frozen at that moment |
| Layers | independent of cases 1 and 2; their arms kept as columns (D7) |
| Exposure | `limit_meter_reached` at 70%, logged in both arms |
| Analysis | intention to treat: every entering account counts, whether or not it hit the limit or saw the wall |
| Reference group | near miss: accounts in either arm that reached 90% in the entry session and never hit the limit; the yardstick for the rationing check |

## Metrics

| Role | Metric | Formula |
|---|---|---|
| Decides | Free → paid within 14 days (D₁₆, counted from entry) | paid_14d ÷ free_14d |
| Must not drop | Messages per week in the Y days after entry (D2) | msgs_wk_sum ÷ users_y; difference in means, SE from the sum and sum of squares |
| Watched | Active 3+ of the 7 days after | active3_7d ÷ users_7d |
| Watched | Pro or Max moved up or turned on credits within Y days (D₁₉) | moved_up_y ÷ paid_y |
| Watched, after the test | 60-day retention by upgrade trigger | payers still paying at day 60 ÷ payers, by `plan_changed.trigger` |
| Explains | Took the fresh chat; wall picks | fresh_tap ÷ meter_shown; pick_x ÷ wall_shown |
| Guardrail | Upsells shown in protected chats | count, must be 0 |
| Guardrail | Push turned off, email unsubscribes | per send, against the control's sends |

## Rationing check

Kill if: usage of just-hit users matches near-miss users at 95–99% within 7 days

R = mean messages in the 7 days after entry for accounts that hit the limit in their entry session ÷ the same for near-miss accounts. Read it on the control arm first: R₀ at 95–99% means hitting the limit doesn't make people hold back, so the bet has little to win. In the new arm, R₁ closer to 100% than R₀ is the rationing the new moment removes. Hit and near miss happen after the meter, so R₁ against R₀ explains the result; it doesn't decide it.

## Sample and decision

- Planned sample per arm: N = 16 · p(1 − p) ÷ δ², where p = today's 14-day free → paid rate for entering accounts and δ = the smallest lift worth shipping, set before launch (6.5)
- Read once, at N, after every account in it has passed day 14 and day Y
- Ship when the 95% interval on free → paid within 14 days sits above zero and messages per week don't drop
- Stop on the kill rule above, or when protected-chat upsells are above zero and can't be fixed within the stage
- Sample ratio check across the arms at every stage; a failed check pauses the readout
