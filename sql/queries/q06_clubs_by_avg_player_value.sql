-- Q6. Top 10 clubs by average player market value (valuations since 2022, clubs with > 10 players)
-- Each valuation is attributed to the club the player was at on that date
-- (player_valuations.current_club_id), not to the club he plays for today.
SELECT
    c.name AS club,
    ROUND(AVG(pv.market_value_in_eur) / 1e6, 2) AS avg_value_million_eur,
    COUNT(DISTINCT pv.player_id) AS players
FROM player_valuations pv
JOIN clubs c ON c.club_id = pv.current_club_id
WHERE pv.valuation_date >= DATE '2022-01-01'
GROUP BY c.club_id, c.name
HAVING COUNT(DISTINCT pv.player_id) > 10
ORDER BY avg_value_million_eur DESC
LIMIT 10;
