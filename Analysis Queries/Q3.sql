SELECT 
    c.competition_code AS competition,
    SUM(a.goals) AS total_goals
FROM appearances a
JOIN competitions c ON a.competition_id = c.competition_id
GROUP BY c.competition_code
ORDER BY total_goals DESC
LIMIT 5;
