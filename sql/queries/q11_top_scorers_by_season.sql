-- Q11. Best single-season goal tallies in one competition
-- Uses players.name instead of trimming 'Unknown' placeholders off first/last names: the old
-- TRIM(BOTH 'Unknown ' FROM ...) removed any of those letters from both ends of a name.
SELECT
    p.name AS player_name,
    c.name AS competition,
    g.season,
    SUM(a.goals) AS goals
FROM appearances a
JOIN games g        ON g.game_id = a.game_id
JOIN players p      ON p.player_id = a.player_id
JOIN competitions c ON c.competition_id = g.competition_id
GROUP BY p.player_id, p.name, c.competition_id, c.name, g.season
ORDER BY goals DESC
LIMIT 10;
