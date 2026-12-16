-- Q17. Goals + assists per game (minimum 20 appearances)
SELECT
    p.name AS player_name,
    COUNT(*) AS games,
    SUM(a.goals + a.assists) AS goal_contributions,
    ROUND(SUM(a.goals + a.assists)::numeric / COUNT(*), 2) AS contributions_per_game
FROM appearances a
JOIN players p ON p.player_id = a.player_id
GROUP BY p.player_id, p.name
HAVING COUNT(*) >= 20
ORDER BY contributions_per_game DESC
LIMIT 10;
