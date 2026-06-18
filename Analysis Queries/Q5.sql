-- 5. Club with Most Player Appearances
SELECT 
    c.club_code AS club_name, 
    COUNT(*) AS total_appearances
FROM appearances a
JOIN players p ON a.player_id = p.player_id
JOIN clubs c ON p.current_club_id = c.club_id
GROUP BY c.club_code
ORDER BY total_appearances DESC
LIMIT 10;