-- 10. Most Common Formations in Winning Teams
SELECT 
    g.home_club_formation AS formation,
    COUNT(*) AS wins_with_formation
FROM games g
JOIN club_games cg ON g.game_id = cg.game_id AND g.home_club_id = cg.club_id
WHERE cg.is_win = 1 AND g.home_club_formation IS NOT NULL
GROUP BY g.home_club_formation
ORDER BY wins_with_formation DESC
LIMIT 5;