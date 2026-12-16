-- Q5. The 10 clubs with the most player appearances
-- Uses appearances.player_club_id (the club the player played for in that game), not the
-- player's current club, so a player's past appearances count for the club he played for.
SELECT
    COALESCE(c.name, 'Club ' || a.player_club_id) AS club,
    COUNT(*) AS total_appearances,
    COUNT(DISTINCT a.player_id) AS distinct_players
FROM appearances a
LEFT JOIN clubs c ON c.club_id = a.player_club_id
GROUP BY a.player_club_id, c.name
ORDER BY total_appearances DESC
LIMIT 10;
