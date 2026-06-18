SELECT 
    TRIM(BOTH 'Unknown ' FROM CONCAT(p.first_name, ' ', p.last_name)) AS player_name,
    comp.competition_code AS competition,
    g.season,
    COUNT(*) AS goals
FROM game_events ge
JOIN games g ON ge.game_id = g.game_id
JOIN players p ON ge.player_id = p.player_id
JOIN competitions comp ON g.competition_id = comp.competition_id
WHERE ge.description ILIKE '%goal%'
GROUP BY player_name, comp.competition_code, g.season
ORDER BY goals DESC
LIMIT 10;
