# Dashboard: the limit moment test

[Open the dashboard](https://claude.ai/artifact/PfQRUvjrLPnkGjSQbFfc6M)

What it shows: free → paid within 14 days for the new limit moment vs today's limit message, messages per week in the Y days after entry, lift with a 95% interval on every rate, the rationing check with the kill rule, who saw the heads-up and what people pick at the wall, protected-chat upsells, and cohorts by entry week. Until data is connected, every number shows as a placeholder (N₁, C₁, Δ₁…) with its formula.

## Connect it

1. Log the events in [../instrumentation.md](../instrumentation.md), in both arms.
2. Map the table and event names in [limit-moment-cohorts.sql](limit-moment-cohorts.sql) to the warehouse and set Y at its top (D2). It is written for BigQuery.
3. Either replace the dashboard's data file (Sources → Limit moment cohorts) with the query's export, or turn the source into a live query on the warehouse connector.

The page reads one row per entry week, arm and plan with the columns listed in the instrumentation doc. Every number on it comes from that table.

Anyone who can open the dashboard can read its data file. Share it only with the test team.
