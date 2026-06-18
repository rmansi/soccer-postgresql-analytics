-- 12. Top 10 Most Valuable Players Over Time
SELECT 
    TRIM(BOTH 'Unknown ' FROM CONCAT(p.first_name, ' ', p.last_name)) AS player_name,
    COUNT(*) AS updates,
    MAX(pv.market_value_in_eur) AS max_value,
    MIN(pv.market_value_in_eur) AS min_value,
    (MAX(pv.market_value_in_eur) - MIN(pv.market_value_in_eur)) AS change,
    ROUND(AVG(pv.market_value_in_eur), 2) AS avg_value
FROM player_valuations pv
JOIN players p ON p.player_id = pv.player_id
GROUP BY player_name
ORDER BY change DESC
LIMIT 10;