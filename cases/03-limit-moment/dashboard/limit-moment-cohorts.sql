-- The limit moment: one row per entry week, arm and plan.
-- BigQuery standard SQL. Table and event names are placeholders: map them to the warehouse.
-- A user enters the test, and is assigned an arm, the first time they reach 70% of a session's limit.
-- Both arms log that moment; only the new arm sees the meter. Entering before the limit keeps the arms comparable:
-- the fresh-chat offer changes who goes on to hit the limit, so the test can't start at the hit.
-- Counts that need a full window (7 days, 14 days, Y days) fill in only for users whose window has passed.
WITH params AS (
  SELECT 14 AS y_days       -- Y in the strategy: days after entry for messages per week and Pro/Max moves; set before launch
),
assigned AS (
  SELECT a.user_id,
         a.arm,                                                   -- 'new_moment' or 'control' (today's limit message)
         IF(a.plan_at_assignment = 'free', 'free', 'paid') AS plan,  -- paid = Pro, Max or Ultra
         a.assigned_at AS entered_at,
         a.session_id AS entry_session,                           -- the usage session in which the user reached 70%
         DATE_TRUNC(DATE(a.assigned_at), WEEK(MONDAY)) AS cohort_week
  FROM experiment_assignments AS a
  WHERE a.experiment = 'limit_moment'
),
ev AS (
  SELECT e.user_id, e.event_name, e.ts, e.props,
         TIMESTAMP_DIFF(e.ts, s.entered_at, SECOND) / 86400 AS day_after
  FROM events AS e
  JOIN assigned AS s USING (user_id)
  WHERE e.ts >= s.entered_at
    AND e.ts < TIMESTAMP_ADD(s.entered_at, INTERVAL 30 DAY)
),
per_user AS (
  SELECT
    s.user_id, s.arm, s.plan, s.cohort_week,
    s.entered_at <= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 7 DAY) AS done_7d,
    s.entered_at <= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 14 DAY) AS done_14d,
    s.entered_at <= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL p.y_days DAY) AS done_y,
    -- how far the entry session went: hit the limit, or a near miss (reached 90%, never hit)
    LOGICAL_OR(ev.event_name = 'limit_hit' AND JSON_VALUE(ev.props, '$.session_id') = s.entry_session) AS just_hit,
    LOGICAL_OR(ev.event_name = 'limit_meter_reached' AND JSON_VALUE(ev.props, '$.session_id') = s.entry_session
               AND JSON_VALUE(ev.props, '$.pct') = '90') AS reached_90,
    COUNTIF(ev.event_name = 'message_sent' AND ev.day_after < 7) AS msgs_7d,
    COUNT(DISTINCT IF(ev.event_name = 'message_sent' AND ev.day_after < 7, DATE(ev.ts), NULL)) AS days_7d,
    COUNTIF(ev.event_name = 'message_sent' AND ev.day_after < p.y_days) * 7 / p.y_days AS msgs_wk,
    -- free users who start any paid plan within 14 days
    LOGICAL_OR(s.plan = 'free' AND ev.event_name = 'plan_changed' AND ev.day_after < 14
               AND JSON_VALUE(ev.props, '$.from_plan') = 'free') AS paid_14d,
    -- paid users who move up a plan or turn on usage credits within Y days
    LOGICAL_OR(s.plan = 'paid' AND ev.day_after < p.y_days AND (
                 ev.event_name = 'usage_credits_enabled'
                 OR (ev.event_name = 'plan_changed'
                     AND CASE JSON_VALUE(ev.props, '$.to_plan') WHEN 'pro' THEN 1 WHEN 'max' THEN 2 WHEN 'ultra' THEN 3 ELSE 0 END
                       > CASE JSON_VALUE(ev.props, '$.from_plan') WHEN 'pro' THEN 1 WHEN 'max' THEN 2 WHEN 'ultra' THEN 3 ELSE 0 END))) AS moved_up_y,
    LOGICAL_OR(ev.event_name = 'limit_meter_reached' AND JSON_VALUE(ev.props, '$.shown') = 'true') AS meter_shown,
    LOGICAL_OR(ev.event_name = 'fresh_chat_offer_tapped' AND JSON_VALUE(ev.props, '$.choice') = 'fresh') AS fresh_tap,
    LOGICAL_OR(ev.event_name = 'limit_wall_shown' AND JSON_VALUE(ev.props, '$.variant') != 'care') AS wall_shown,
    LOGICAL_OR(ev.event_name = 'limit_wall_choice' AND JSON_VALUE(ev.props, '$.choice') = 'upgrade') AS pick_upgrade,
    LOGICAL_OR(ev.event_name = 'limit_wall_choice' AND JSON_VALUE(ev.props, '$.choice') = 'wait') AS pick_wait,
    LOGICAL_OR(ev.event_name = 'limit_wall_choice' AND JSON_VALUE(ev.props, '$.choice') = 'credits') AS pick_credits,
    -- walls with an upgrade or credits option shown in a chat matched to emotional support or companionship; must stay 0 in the new arm
    COUNTIF(ev.event_name = 'limit_wall_shown' AND JSON_VALUE(ev.props, '$.variant') != 'care'
            AND JSON_VALUE(ev.props, '$.protected_chat') = 'true') AS protected_upsell
  FROM assigned AS s
  CROSS JOIN params AS p
  LEFT JOIN ev USING (user_id)
  GROUP BY s.user_id, s.arm, s.plan, s.cohort_week, s.entered_at, p.y_days
)
SELECT
  FORMAT_DATE('%Y-%m-%d', cohort_week) AS cohort_week,
  arm,
  plan,
  COUNT(*) AS users,
  COUNTIF(done_7d) AS users_7d,
  COUNTIF(done_7d AND days_7d >= 3) AS active3_7d,
  COUNTIF(done_7d AND just_hit) AS hit_users_7d,
  SUM(IF(done_7d AND just_hit, msgs_7d, 0)) AS hit_msgs_7d,
  COUNTIF(done_7d AND reached_90 AND NOT just_hit) AS near_users_7d,
  SUM(IF(done_7d AND reached_90 AND NOT just_hit, msgs_7d, 0)) AS near_msgs_7d,
  COUNTIF(done_y) AS users_y,
  SUM(IF(done_y, msgs_wk, 0)) AS msgs_wk_sum,
  SUM(IF(done_y, msgs_wk * msgs_wk, 0)) AS msgs_wk_sumsq,
  COUNTIF(plan = 'free' AND done_14d) AS free_14d,
  COUNTIF(plan = 'free' AND done_14d AND paid_14d) AS paid_14d,
  COUNTIF(plan = 'paid' AND done_y) AS paid_y,
  COUNTIF(plan = 'paid' AND done_y AND moved_up_y) AS moved_up_y,
  COUNTIF(meter_shown) AS meter_shown,
  COUNTIF(fresh_tap) AS fresh_tap,
  COUNTIF(wall_shown) AS wall_shown,
  COUNTIF(pick_upgrade) AS pick_upgrade,
  COUNTIF(pick_wait) AS pick_wait,
  COUNTIF(pick_credits) AS pick_credits,
  SUM(protected_upsell) AS protected_upsell
FROM per_user
GROUP BY 1, 2, 3
ORDER BY 1, 2, 3
