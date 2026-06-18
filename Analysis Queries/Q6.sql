-- 6. Top 10 Clubs by Average Player Market Value
SELECT 
    c.club_code AS club_name,
    ROUND(AVG(pv.market_value_in_eur) / 1000000.0, 2) AS avg_market_value_million,
    COUNT(DISTINCT pv.player_id) AS players_count
FROM clubs c
JOIN players p ON c.club_id = p.current_club_id
JOIN player_valuations pv ON p.player_id = pv.player_id
GROUP BY c.club_code
HAVING COUNT(DISTINCT pv.player_id) > 10
ORDER BY avg_market_value_million DESC
LIMIT 10;
