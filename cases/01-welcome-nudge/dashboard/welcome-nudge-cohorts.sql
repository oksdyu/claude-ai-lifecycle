-- Welcome nudge holdout test: one row per sign-up cohort week and arm.
-- BigQuery standard SQL. Table and event names are placeholders: map them to the warehouse.
-- Day-30 and week-4 counts fill in only for cohorts old enough (users_d30, users_w4 stay 0 until then).
WITH assigned AS (
  SELECT a.user_id, a.arm, u.signup_at,
         DATE_TRUNC(DATE(u.signup_at), WEEK(MONDAY)) AS cohort_week
  FROM experiment_assignments AS a
  JOIN users AS u USING (user_id)
  WHERE a.experiment = 'welcome_nudge'          -- arm: 'nudge' or 'holdout'
    AND u.plan_at_signup = 'free'
),
ev AS (
  SELECT e.user_id, e.event_name, e.ts, e.props
  FROM events AS e
  JOIN assigned AS s USING (user_id)
  WHERE e.ts >= s.signup_at
    AND e.ts < TIMESTAMP_ADD(s.signup_at, INTERVAL 30 DAY)
),
per_user AS (
  SELECT
    s.user_id, s.arm, s.cohort_week, s.signup_at,
    -- session 1 = the first 30 minutes after sign-up (placeholder definition)
    LOGICAL_OR(ev.event_name = 'answer_rendered' AND ev.ts < TIMESTAMP_ADD(s.signup_at, INTERVAL 30 MINUTE)) AS first_answer_s1,
    LOGICAL_OR(ev.event_name = 'welcome_nudge_clicked') AS chip_click,
    LOGICAL_OR(ev.event_name = 'welcome_nudge_sent') AS chip_sent,
    -- prefilled prompt sent without editing (props.edited = false)
    LOGICAL_OR(ev.event_name = 'welcome_nudge_sent' AND JSON_VALUE(ev.props, '$.edited') = 'false') AS sent_as_is,
    LOGICAL_OR(ev.event_name = 'followup_chip_clicked') AS followup_click,
    -- claude.ai opened from a nudge email or push link, prompt already in the input
    LOGICAL_OR(ev.event_name = 'welcome_nudge_prefill_opened') AS deeplink_open,
    COUNT(DISTINCT IF(ev.event_name = 'message_sent' AND ev.ts < TIMESTAMP_ADD(s.signup_at, INTERVAL 7 DAY), DATE(ev.ts), NULL)) >= 3 AS active3_w1,
    LOGICAL_OR(ev.event_name = 'message_sent' AND ev.ts >= TIMESTAMP_ADD(s.signup_at, INTERVAL 21 DAY) AND ev.ts < TIMESTAMP_ADD(s.signup_at, INTERVAL 28 DAY)) AS active_w4
  FROM assigned AS s
  LEFT JOIN ev USING (user_id)
  GROUP BY 1, 2, 3, 4
),
use_cases AS (
  SELECT c.user_id, COUNT(DISTINCT c.use_case) AS n_use_cases
  FROM conversation_use_cases AS c
  JOIN assigned AS s USING (user_id)
  WHERE c.started_at < TIMESTAMP_ADD(s.signup_at, INTERVAL 30 DAY)
  GROUP BY 1
),
paid AS (
  SELECT DISTINCT p.user_id
  FROM subscriptions AS p
  JOIN assigned AS s USING (user_id)
  WHERE p.started_at < TIMESTAMP_ADD(s.signup_at, INTERVAL 30 DAY)
),
mail AS (
  -- message_events: one row per email or push event; stream 'onboarding' (both arms) or 'welcome_nudge' (nudge arm, day 2)
  SELECT m.user_id,
         LOGICAL_OR(m.channel = 'email' AND m.event = 'delivered') AS emailed,
         LOGICAL_OR(m.channel = 'email' AND m.event = 'unsubscribed') AS unsubscribed,
         LOGICAL_OR(m.stream = 'welcome_nudge' AND m.event = 'delivered') AS nudge_mailed
  FROM message_events AS m
  JOIN assigned AS s USING (user_id)
  WHERE m.ts < TIMESTAMP_ADD(s.signup_at, INTERVAL 30 DAY)
  GROUP BY 1
)
SELECT
  FORMAT_DATE('%Y-%m-%d', p.cohort_week) AS cohort_week,
  p.arm,
  COUNT(*) AS new_users,
  COUNTIF(p.first_answer_s1) AS first_answer_s1,
  COUNTIF(p.chip_click) AS chip_click,
  COUNTIF(p.chip_sent) AS chip_sent,
  COUNTIF(p.sent_as_is) AS sent_as_is,
  COUNTIF(p.followup_click) AS followup_click,
  COUNTIF(m.nudge_mailed) AS nudge_mailed,
  COUNTIF(p.deeplink_open) AS deeplink_open,
  COUNTIF(p.active3_w1) AS active3_w1,
  COUNTIF(p.signup_at <= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 28 DAY)) AS users_w4,
  COUNTIF(p.active_w4 AND p.signup_at <= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 28 DAY)) AS active_w4,
  COUNTIF(p.signup_at <= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 30 DAY)) AS users_d30,
  COUNTIF(u.n_use_cases >= 2 AND p.signup_at <= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 30 DAY)) AS multi_use_d30,
  COUNTIF(pd.user_id IS NOT NULL AND p.signup_at <= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 30 DAY)) AS paid_d30,
  COUNTIF(m.emailed) AS emailed,
  COUNTIF(m.unsubscribed) AS unsubscribed
FROM per_user AS p
LEFT JOIN use_cases AS u USING (user_id)
LEFT JOIN paid AS pd USING (user_id)
LEFT JOIN mail AS m USING (user_id)
GROUP BY 1, 2
ORDER BY 1, 2
