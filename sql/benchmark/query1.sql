-- Benchmark query ("Query 1" in the project report).
-- The 10 highest single-game goal tallies, with the opponent's name and code.
-- Kept exactly as benchmarked in the report so the numbers stay comparable,
-- including its unusual HAVING clause (it only drops rows with the minimum
-- number of goals, i.e. 0). scripts/benchmark.py wraps it in
-- EXPLAIN (ANALYZE, BUFFERS, FORMAT JSON).
SELECT
    a.player_name,
    a.goals,
    a.date AS game_date,
    CASE
        WHEN g.home_club_id = a.player_club_id THEN g.away_club_name
        ELSE g.home_club_name
    END AS opponent_name,
    CASE
        WHEN g.home_club_id = a.player_club_id THEN c2.club_code
        ELSE c1.club_code
    END AS opponent_code
FROM appearances a
JOIN games g
    ON a.game_id = g.game_id
LEFT JOIN clubs c1
    ON g.home_club_id = c1.club_id
LEFT JOIN clubs c2
    ON g.away_club_id = c2.club_id
WHERE a.goals IS NOT NULL
GROUP BY
    a.player_name, a.goals, a.date,
    g.home_club_id, g.away_club_id, a.player_club_id,
    g.home_club_name, g.away_club_name,
    c1.club_code, c2.club_code
HAVING a.goals > (
    SELECT MIN(goals) FROM appearances WHERE goals IS NOT NULL
)
ORDER BY a.goals DESC
LIMIT 10
