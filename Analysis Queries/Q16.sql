-- 16. Breakout Young Players (Under 21) With Most Goals
SELECT 
    a.player_name,
    COUNT(*) AS appearances,
    SUM(a.goals) AS total_goals,
    ROUND(AVG(a.minutes_played), 1) AS avg_minutes
FROM appearances a
JOIN players p ON p.player_id = a.player_id
WHERE p.date_of_birth >= CURRENT_DATE - INTERVAL '21 years'
GROUP BY a.player_name
HAVING SUM(a.goals) IS NOT NULL
ORDER BY total_goals DESC
LIMIT 10;