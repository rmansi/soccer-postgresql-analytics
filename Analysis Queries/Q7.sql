-- 7. Most Frequent Goal Scorers in Specific Competitions
SELECT 
    CONCAT(p.first_name, ' ', p.last_name) AS player_name,
    comp.competition_code,
    COUNT(*) AS goals_scored
FROM game_events ge
JOIN players p ON ge.player_id = p.player_id
JOIN games g ON ge.game_id = g.game_id
JOIN competitions comp ON g.competition_id = comp.competition_id
WHERE ge.description ILIKE '%goal%'
GROUP BY player_name, comp.competition_code
ORDER BY goals_scored DESC
LIMIT 15;