-- Q7. Top 15 scorers in a single competition (all seasons)
-- Goals come from appearances.goals, the official per-game tally, rather than from matching
-- '%goal%' in event descriptions.
SELECT
    p.name AS player_name,
    c.name AS competition,
    SUM(a.goals) AS goals
FROM appearances a
JOIN players p      ON p.player_id = a.player_id
JOIN competitions c ON c.competition_id = a.competition_id
GROUP BY p.player_id, p.name, c.competition_id, c.name
ORDER BY goals DESC
LIMIT 15;
