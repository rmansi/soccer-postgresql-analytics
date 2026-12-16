-- Q12. The 10 players with the largest range between their highest and lowest market value
SELECT
    p.name AS player_name,
    COUNT(*) AS valuations,
    MAX(pv.market_value_in_eur) AS max_value,
    MIN(pv.market_value_in_eur) AS min_value,
    MAX(pv.market_value_in_eur) - MIN(pv.market_value_in_eur) AS value_range,
    ROUND(AVG(pv.market_value_in_eur)) AS avg_value
FROM player_valuations pv
JOIN players p ON p.player_id = pv.player_id
GROUP BY p.player_id, p.name
ORDER BY value_range DESC
LIMIT 10;
