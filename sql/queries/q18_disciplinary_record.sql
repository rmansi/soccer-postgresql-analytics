-- Q18. Players with the most red cards, then yellow cards (from appearances)
SELECT
    p.name AS player_name,
    SUM(a.red_cards) AS red_cards,
    SUM(a.yellow_cards) AS yellow_cards,
    COUNT(*) AS appearances
FROM appearances a
JOIN players p ON p.player_id = a.player_id
GROUP BY p.player_id, p.name
ORDER BY red_cards DESC, yellow_cards DESC
LIMIT 10;
