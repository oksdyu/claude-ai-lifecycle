# Dashboard: next capability by style test

[Open the dashboard](https://claude.ai/artifact/MVmPi3LjwRPkNSCXjzNgJK)

What it shows: active in week 4 for by style vs fixed order, lift with a 95% interval on every metric, the lift per style (collaborators as the A/A check), each card arm against no card, card use, protected-chat cards, and cohorts by eligibility week. Until data is connected, every number shows as a placeholder (S₁, F₁, Δ₁…) with its formula.

## Connect it

1. Log the events in [../instrumentation.md](../instrumentation.md).
2. Map the table and event names in [next-capability-cohorts.sql](next-capability-cohorts.sql) to the warehouse. It is written for BigQuery.
3. Either replace the dashboard's data file (Sources → Next capability cohorts) with the query's export, or turn the source into a live query on the warehouse connector.

The page reads one row per eligibility week, arm and style with the columns listed in the instrumentation doc. Every number on it comes from that table.

Anyone who can open the dashboard can read its data file. Share it only with the test team.
