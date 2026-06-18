-- 18. Disciplinary Record: Players with Most Cards
SELECT 
    player_name,
    SUM(yellow_cards) AS total_yellow,
    SUM(red_cards) AS total_red,
    COUNT(*) AS appearances
FROM appearances
GROUP BY player_name
ORDER BY total_red DESC, total_yellow DESC
LIMIT 10;