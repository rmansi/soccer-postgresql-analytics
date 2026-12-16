-- Q4. Market value history of one player (Bukayo Saka; change the name to look up anyone)
SELECT
    pv.valuation_date,
    pv.market_value_in_eur,
    c.name AS club_at_the_time
FROM player_valuations pv
JOIN players p ON p.player_id = pv.player_id
LEFT JOIN clubs c ON c.club_id = pv.current_club_id
WHERE p.name = 'Bukayo Saka'
ORDER BY pv.valuation_date;
