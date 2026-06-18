-- 14. Managerial Impact - Win Ratio per Manager
SELECT 
    own_manager_name,
    COUNT(*) FILTER (WHERE is_win = 1) * 100.0 / COUNT(*) AS win_percentage,
    COUNT(*) AS total_games
FROM club_games
WHERE own_manager_name IS NOT NULL
GROUP BY own_manager_name
HAVING COUNT(*) > 20
ORDER BY win_percentage DESC
LIMIT 10;