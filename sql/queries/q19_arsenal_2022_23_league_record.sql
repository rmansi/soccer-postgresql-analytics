-- Q19. Arsenal's 2022-23 Premier League record, home and away
-- club_id 11 = Arsenal Football Club; season 2022 = 2022-23; GB1 = Premier League.
SELECT
    COALESCE(cg.hosting, 'Total') AS venue,
    COUNT(*) AS played,
    COUNT(*) FILTER (WHERE cg.own_goals > cg.opponent_goals)  AS won,
    COUNT(*) FILTER (WHERE cg.own_goals = cg.opponent_goals)  AS drawn,
    COUNT(*) FILTER (WHERE cg.own_goals < cg.opponent_goals)  AS lost,
    SUM(cg.own_goals) AS goals_for,
    SUM(cg.opponent_goals) AS goals_against,
    3 * COUNT(*) FILTER (WHERE cg.own_goals > cg.opponent_goals)
      + COUNT(*) FILTER (WHERE cg.own_goals = cg.opponent_goals) AS points
FROM club_games cg
JOIN games g ON g.game_id = cg.game_id
WHERE cg.club_id = 11
  AND g.competition_id = 'GB1'
  AND g.season = 2022
GROUP BY ROLLUP (cg.hosting)
ORDER BY venue DESC;
