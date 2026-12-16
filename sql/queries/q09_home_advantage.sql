-- Q9. Clubs with the best home win percentage (more than 10 home games)
SELECT
    c.name AS club,
    ROUND(100.0 * COUNT(*) FILTER (WHERE cg.is_win = 1) / COUNT(*), 1) AS home_win_pct,
    COUNT(*) AS home_games
FROM club_games cg
JOIN clubs c ON c.club_id = cg.club_id
WHERE cg.hosting = 'Home'
GROUP BY c.club_id, c.name
HAVING COUNT(*) > 10
ORDER BY home_win_pct DESC
LIMIT 10;
