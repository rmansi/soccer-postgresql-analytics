-- Q3. The 5 competitions with the most goals scored
SELECT
    c.name AS competition,
    c.country_name,
    SUM(a.goals) AS total_goals,
    COUNT(DISTINCT a.game_id) AS games,
    ROUND(SUM(a.goals)::numeric / COUNT(DISTINCT a.game_id), 2) AS goals_per_game
FROM appearances a
JOIN competitions c ON c.competition_id = a.competition_id
GROUP BY c.competition_id, c.name, c.country_name
ORDER BY total_goals DESC
LIMIT 5;
