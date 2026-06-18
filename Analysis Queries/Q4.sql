-- 4. Player Market Value Trend (Lionel Messi)
SELECT 
    valuation_date, 
    market_value_in_eur
FROM player_valuations
WHERE player_id IN (
    SELECT player_id 
    FROM players 
    WHERE CONCAT(first_name, ' ', last_name) ILIKE '%Messi%'
)
ORDER BY valuation_date;