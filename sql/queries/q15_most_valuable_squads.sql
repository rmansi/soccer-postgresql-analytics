-- Q15. The 10 most valuable current squads
-- clubs.total_market_value is empty in this release of the dataset, so squad value is summed from
-- each player's current market value.
SELECT
    c.name AS club,
    COUNT(*) AS players_valued,
    ROUND(SUM(p.market_value_in_eur) / 1e6, 1) AS squad_value_million_eur,
    c.average_age,
    c.foreigners_percentage
FROM players p
JOIN clubs c ON c.club_id = p.current_club_id
WHERE p.market_value_in_eur IS NOT NULL
  AND p.last_season = (SELECT MAX(last_season) FROM players)
GROUP BY c.club_id, c.name, c.average_age, c.foreigners_percentage
ORDER BY squad_value_million_eur DESC
LIMIT 10;
