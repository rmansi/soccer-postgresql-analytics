-- Q2. Top 10 goal scorers per 90 minutes (minimum 500 minutes played)
-- Grouped by player_id, so two players with the same name are never merged.
SELECT
    p.name AS player_name,
    SUM(a.goals) AS goals,
    SUM(a.minutes_played) AS minutes,
    ROUND(SUM(a.goals) * 90.0 / NULLIF(SUM(a.minutes_played), 0), 2) AS goals_per_90
FROM appearances a
JOIN players p ON p.player_id = a.player_id
GROUP BY p.player_id, p.name
HAVING SUM(a.minutes_played) > 500
ORDER BY goals_per_90 DESC
LIMIT 10;
