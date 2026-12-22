SELECT 
    DATE_TRUNC('month',search_date) AS month,
    search_term AS role,
    count(*) AS postings
FROM {{ref("job_posting")}}
GROUP BY month,role
ORDER BY month,role