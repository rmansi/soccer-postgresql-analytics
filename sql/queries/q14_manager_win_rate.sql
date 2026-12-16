-- Q14. Managers with the highest win percentage (more than 20 games)
SELECT
    own_manager_name AS manager,
    ROUND(100.0 * COUNT(*) FILTER (WHERE is_win = 1) / COUNT(*), 1) AS win_pct,
    COUNT(*) AS games
FROM club_games
WHERE own_manager_name IS NOT NULL
GROUP BY own_manager_name
HAVING COUNT(*) > 20
ORDER BY win_pct DESC
LIMIT 10;
