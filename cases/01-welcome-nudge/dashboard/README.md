# Dashboard: welcome nudge holdout test

[Open the dashboard](https://claude.ai/artifact/EZh9aEHnFVkmdRGpJ3jvQ2)

What it shows: free → paid by day 30 for nudge and holdout, lift with a 95% interval on every metric, the nudge-only metrics, and cohorts by sign-up week. Until data is connected, every number shows as a placeholder (T₁, H₁, Δ₁…) with its formula.

## Connect it

1. Log the events in [../instrumentation.md](../instrumentation.md).
2. Map the table and event names in [welcome-nudge-cohorts.sql](welcome-nudge-cohorts.sql) to the warehouse. It is written for BigQuery.
3. Either replace the dashboard's data file (Sources → Holdout test cohorts) with the query's export, or turn the source into a live query on the warehouse connector.

The page reads one row per sign-up week and arm with the columns listed in the instrumentation doc. Every number on it comes from that table.

Anyone who can open the dashboard can read its data file. Share it only with the test team.
