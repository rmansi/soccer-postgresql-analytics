-- 15. Clubs with Highest Average Market Value
SELECT 
    club_code AS club_name,
    ROUND(AVG(total_market_value)::numeric, 2) AS avg_market_value,
    ROUND(AVG(average_age)::numeric, 2) AS avg_age,
    ROUND(AVG(foreigners_percentage)::numeric, 2) AS avg_foreign_percent
FROM clubs
GROUP BY club_code
ORDER BY avg_market_value DESC
LIMIT 10;