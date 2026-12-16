-- Q16. Most goals scored by players while they were under 21
-- Age is measured on the date of each appearance, not against today's date.
SELECT
    p.name AS player_name,
    COUNT(*) AS appearances_u21,
    SUM(a.goals) AS goals_u21,
    ROUND(AVG(a.minutes_played), 1) AS avg_minutes
FROM appearances a
JOIN players p ON p.player_id = a.player_id
WHERE p.date_of_birth IS NOT NULL
  AND a.date < p.date_of_birth + INTERVAL '21 years'
GROUP BY p.player_id, p.name
ORDER BY goals_u21 DESC
LIMIT 10;
