-- Q20. Arsenal's top goal contributors in 2022-23, all competitions
SELECT
    p.name AS player_name,
    p.position,
    COUNT(*) AS appearances,
    SUM(a.minutes_played) AS minutes,
    SUM(a.goals) AS goals,
    SUM(a.assists) AS assists,
    SUM(a.goals + a.assists) AS goal_contributions
FROM appearances a
JOIN games g   ON g.game_id = a.game_id
JOIN players p ON p.player_id = a.player_id
WHERE a.player_club_id = 11
  AND g.season = 2022
GROUP BY p.player_id, p.name, p.position
ORDER BY goal_contributions DESC, goals DESC
LIMIT 10;
