-- Q8. Players with the most red and yellow cards, from match events
-- Cards are game_events with type = 'Cards'. A second yellow counts as a sending-off.
-- The original version matched description ILIKE '%red%', which also counted every penalty
-- shoot-out kick described as 'Scored'.
SELECT
    p.name AS player_name,
    COUNT(*) FILTER (WHERE ge.description ILIKE '%Yellow card%')                    AS yellow_cards,
    COUNT(*) FILTER (WHERE ge.description ILIKE '%Red card%'
                        OR ge.description ILIKE '%Second yellow%')                  AS sending_offs
FROM game_events ge
JOIN players p ON p.player_id = ge.player_id
WHERE ge.type = 'Cards'
GROUP BY p.player_id, p.name
ORDER BY sending_offs DESC, yellow_cards DESC
LIMIT 10;
