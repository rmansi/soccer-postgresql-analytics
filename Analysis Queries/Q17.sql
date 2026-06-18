-- 17. Player Consistency Index (Games Played & Contribution)
SELECT 
    a.player_name,
    COUNT(*) AS matches_played,
    SUM(a.goals + a.assists) AS total_contribution,
    ROUND(SUM(a.goals + a.assists) * 1.0 / COUNT(*), 2) AS contribution_per_game
FROM appearances a
GROUP BY a.player_name
HAVING COUNT(*) >= 20
ORDER BY contribution_per_game DESC
LIMIT 10;
