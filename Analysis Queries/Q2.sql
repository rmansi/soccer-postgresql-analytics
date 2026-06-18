SELECT 
    CONCAT(p.first_name, ' ', p.last_name) AS player_name,
    SUM(a.goals)::FLOAT / NULLIF(SUM(a.minutes_played), 0) AS goal_rate
FROM appearances a
JOIN players p ON a.player_id = p.player_id
WHERE 
    p.first_name IS NOT NULL AND p.last_name IS NOT NULL AND
    LOWER(p.first_name) <> 'unknown' AND LOWER(p.last_name) <> 'unknown'
GROUP BY p.first_name, p.last_name
HAVING SUM(a.minutes_played) > 500
ORDER BY goal_rate DESC
LIMIT 10;
