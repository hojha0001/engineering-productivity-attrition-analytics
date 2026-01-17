-- Monthly snapshot of engineering activity and people signals

SELECT
    a.employee_id,
    a.month,
    a.commits,
    a.prs_merged,
    a.deployments,
    a.review_turnaround_days,
    p.engagement_score,
    p.performance_rating,
    p.attrition_flag
FROM engineering_activity a
JOIN people_signals p
    ON a.employee_id = p.employee_id
   AND a.month = p.month;
