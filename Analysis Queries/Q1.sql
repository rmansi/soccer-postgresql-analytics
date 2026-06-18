WITH player_event_score AS (
    SELECT 
        ge.player_id,
        ge.game_id,
        SUM(
            CASE 
                WHEN ge.description ILIKE '%goal%' THEN 5
                WHEN ge.description ILIKE '%card%' THEN -2
                WHEN ge.description ILIKE '%shootout%' THEN 1
                WHEN ge.description ILIKE '%sub%' THEN 0.5
                ELSE 0
            END
        ) AS game_score
    FROM game_events ge
    WHERE ge.player_id IS NOT NULL
    GROUP BY ge.player_id, ge.game_id
),
player_avg_rating AS (
    SELECT 
        p.player_id,
        CONCAT(p.first_name, ' ', p.last_name) AS player_name,
        COUNT(*) AS matches_played,
        ROUND(AVG(pe.game_score), 2) AS avg_rating
    FROM player_event_score pe
    JOIN players p ON p.player_id = pe.player_id
    GROUP BY p.player_id, player_name
    HAVING COUNT(*) > 20
)
SELECT 
    player_name, 
    avg_rating, 
    matches_played
FROM player_avg_rating
ORDER BY avg_rating DESC
LIMIT 10;
