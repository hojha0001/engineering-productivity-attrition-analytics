-- feature_engineering.sql
SELECT
  e.employee_id,
  AVG(a.commits) OVER (PARTITION BY e.employee_id ORDER BY a.month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS avg_commits_3m,
  AVG(a.review_turnaround_days) OVER (...) AS avg_review_time_3m,
  AVG(p.engagement_score) OVER (...) AS avg_engagement_3m,
  p.attrition_flag
FROM employees e
JOIN engineering_activity a USING (employee_id)
JOIN people_signals p USING (employee_id);
