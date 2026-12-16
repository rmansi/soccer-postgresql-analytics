-- Q1. Top 10 players by a custom event-based performance rating (minimum 20 appearances)
-- Rating per appearance = (5 per goal + 1 per scored shoot-out penalty - 2 per card) / appearances.
-- Events are classified by game_events.type. The original matched the free-text description:
-- '%card%' missed second-yellow cards, '%shootout%' never matched (shoot-out kicks are described as
-- 'Scored' or 'Saved'), and own goals earned the player +5. Own goals now score nothing.
WITH event_points AS (
    SELECT
        ge.player_id,
        SUM(CASE
                WHEN ge.type = 'Goals' AND ge.description NOT ILIKE '%Own-goal%' THEN 5
                WHEN ge.type = 'Shootout' AND ge.description ILIKE '%Scored%'     THEN 1
                WHEN ge.type = 'Cards'                                           THEN -2
                ELSE 0
            END) AS points
    FROM game_events ge
    WHERE ge.player_id IS NOT NULL
    GROUP BY ge.player_id
),
apps AS (
    SELECT player_id, COUNT(*) AS appearances
    FROM appearances
    GROUP BY player_id
    HAVING COUNT(*) >= 20
)
SELECT
    p.name AS player_name,
    a.appearances,
    COALESCE(e.points, 0) AS total_points,
    ROUND(COALESCE(e.points, 0)::numeric / a.appearances, 2) AS rating_per_appearance
FROM apps a
JOIN players p ON p.player_id = a.player_id
LEFT JOIN event_points e ON e.player_id = a.player_id
ORDER BY rating_per_appearance DESC
LIMIT 10;
