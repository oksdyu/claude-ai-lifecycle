-- Next capability by collaboration style: one row per eligibility week, arm and style.
-- BigQuery standard SQL. Table and event names are placeholders: map them to the warehouse.
-- Week-4 and day-30 counts fill in only for cohorts old enough (users_w4, free_d30 stay 0 until then).
WITH assigned AS (
  -- one row per user, written the first time the user becomes eligible (see the case 2 docs for the rule)
  SELECT a.user_id,
         a.arm,                                   -- 'by_style', 'fixed_order' or 'no_card'
         a.style,                                 -- 'delegator', 'collaborator' or 'learner', frozen at assignment
         a.assigned_at AS eligible_at,
         a.plan_at_assignment,                    -- 'free' or a paid plan
         DATE_TRUNC(DATE(a.assigned_at), WEEK(MONDAY)) AS cohort_week
  FROM experiment_assignments AS a
  WHERE a.experiment = 'next_capability'
),
ev AS (
  SELECT e.user_id, e.event_name, e.ts, e.props
  FROM events AS e
  JOIN assigned AS s USING (user_id)
  WHERE e.ts >= s.eligible_at
    AND e.ts < TIMESTAMP_ADD(s.eligible_at, INTERVAL 30 DAY)
),
first_use AS (
  -- capabilities the user used for the first time within 14 days: scheduled_task, project, learning
  SELECT ev.user_id, JSON_VALUE(ev.props, '$.capability') AS capability, MIN(ev.ts) AS first_ts
  FROM ev
  JOIN assigned AS s USING (user_id)
  WHERE ev.event_name = 'capability_used'
    AND JSON_VALUE(ev.props, '$.first_use') = 'true'
    AND ev.ts < TIMESTAMP_ADD(s.eligible_at, INTERVAL 14 DAY)
  GROUP BY 1, 2
),
kept AS (
  -- the same capability used again in days 15-28
  SELECT DISTINCT f.user_id
  FROM first_use AS f
  JOIN ev ON ev.user_id = f.user_id
         AND ev.event_name = 'capability_used'
         AND JSON_VALUE(ev.props, '$.capability') = f.capability
  JOIN assigned AS s ON s.user_id = f.user_id
  WHERE ev.ts >= TIMESTAMP_ADD(s.eligible_at, INTERVAL 14 DAY)
    AND ev.ts < TIMESTAMP_ADD(s.eligible_at, INTERVAL 28 DAY)
),
per_user AS (
  SELECT
    s.user_id, s.arm, s.style, s.cohort_week, s.eligible_at, s.plan_at_assignment,
    LOGICAL_OR(ev.event_name = 'capability_card_shown') AS card_shown,
    LOGICAL_OR(ev.event_name = 'capability_card_clicked') AS card_click,
    LOGICAL_OR(ev.event_name = 'capability_card_dismissed') AS card_dismiss,
    -- cards shown in a chat the classifier matched to emotional support or companionship (props.protected_chat = true); must stay 0
    COUNTIF(ev.event_name = 'capability_card_shown' AND JSON_VALUE(ev.props, '$.protected_chat') = 'true') AS protected_shown,
    -- active in week 4 = sent a message in days 22-28 after eligibility
    LOGICAL_OR(ev.event_name = 'message_sent'
               AND ev.ts >= TIMESTAMP_ADD(s.eligible_at, INTERVAL 21 DAY)
               AND ev.ts < TIMESTAMP_ADD(s.eligible_at, INTERVAL 28 DAY)) AS active_w4
  FROM assigned AS s
  LEFT JOIN ev USING (user_id)
  GROUP BY 1, 2, 3, 4, 5, 6
),
paid AS (
  SELECT DISTINCT p.user_id
  FROM subscriptions AS p
  JOIN assigned AS s USING (user_id)
  WHERE s.plan_at_assignment = 'free'
    AND p.started_at >= s.eligible_at
    AND p.started_at < TIMESTAMP_ADD(s.eligible_at, INTERVAL 30 DAY)
)
SELECT
  FORMAT_DATE('%Y-%m-%d', p.cohort_week) AS cohort_week,
  p.arm,
  p.style,
  COUNT(*) AS users,
  COUNTIF(p.card_shown) AS card_shown,
  COUNTIF(p.card_click) AS card_click,
  COUNTIF(p.card_dismiss) AS card_dismiss,
  COUNT(DISTINCT f.user_id) AS new_cap_d14,
  COUNT(DISTINCT k.user_id) AS kept_w4,
  COUNTIF(p.eligible_at <= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 28 DAY)) AS users_w4,
  COUNTIF(p.active_w4 AND p.eligible_at <= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 28 DAY)) AS active_w4,
  COUNTIF(p.plan_at_assignment = 'free' AND p.eligible_at <= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 30 DAY)) AS free_d30,
  COUNTIF(pd.user_id IS NOT NULL AND p.eligible_at <= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 30 DAY)) AS paid_d30,
  SUM(p.protected_shown) AS protected_shown
FROM per_user AS p
LEFT JOIN (SELECT DISTINCT user_id FROM first_use) AS f USING (user_id)
LEFT JOIN kept AS k USING (user_id)
LEFT JOIN paid AS pd USING (user_id)
GROUP BY 1, 2, 3
ORDER BY 1, 2, 3
