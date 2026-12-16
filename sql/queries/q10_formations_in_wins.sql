-- Q10. Win rate by formation (formations used at least 100 times)
-- Counts both the home and the away team's formation; the original only looked at home teams.
WITH club_formations AS (
    SELECT
        CASE WHEN cg.hosting = 'Home' THEN g.home_club_formation ELSE g.away_club_formation END AS formation,
        cg.is_win
    FROM club_games cg
    JOIN games g ON g.game_id = cg.game_id
)
SELECT
    formation,
    COUNT(*) AS games,
    COUNT(*) FILTER (WHERE is_win = 1) AS wins,
    ROUND(100.0 * COUNT(*) FILTER (WHERE is_win = 1) / COUNT(*), 1) AS win_pct
FROM club_formations
WHERE formation IS NOT NULL
GROUP BY formation
HAVING COUNT(*) >= 100
ORDER BY wins DESC
LIMIT 5;
