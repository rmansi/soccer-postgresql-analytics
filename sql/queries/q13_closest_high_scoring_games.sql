-- Q13. The highest-scoring games decided by at most one goal
SELECT
    g.season,
    g.date,
    g.home_club_name AS home_team,
    g.away_club_name AS away_team,
    g.home_club_goals,
    g.away_club_goals,
    g.home_club_goals + g.away_club_goals AS total_goals
FROM games g
WHERE g.home_club_goals IS NOT NULL
  AND g.away_club_goals IS NOT NULL
  AND ABS(g.home_club_goals - g.away_club_goals) <= 1
ORDER BY total_goals DESC, g.date DESC
LIMIT 10;
