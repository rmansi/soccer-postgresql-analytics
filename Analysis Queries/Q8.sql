-- 8. Players with the Highest Number of Yellow and Red Cards
SELECT 
    CONCAT(p.first_name, ' ', p.last_name) AS player_name,
    SUM(CASE WHEN ge.description ILIKE '%yellow%' THEN 1 ELSE 0 END) AS total_yellow_cards,
    SUM(CASE WHEN ge.description ILIKE '%red%' THEN 1 ELSE 0 END) AS total_red_cards
FROM game_events ge
JOIN players p ON ge.player_id = p.player_id
GROUP BY player_name
ORDER BY total_red_cards DESC, total_yellow_cards DESC
LIMIT 10;