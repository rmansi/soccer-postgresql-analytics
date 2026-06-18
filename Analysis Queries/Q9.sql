-- 9. Clubs with Best Home Advantage
SELECT 
    c.club_code AS club_name,
    ROUND(100.0 * COUNT(CASE WHEN cg.is_win = 1 THEN 1 END) / COUNT(*), 2) AS home_win_percentage,
    COUNT(*) AS home_games_played
FROM club_games cg
JOIN clubs c ON cg.club_id = c.club_id
WHERE cg.hosting ILIKE 'Home'
GROUP BY c.club_code
HAVING COUNT(*) > 10
ORDER BY home_win_percentage DESC
LIMIT 10;