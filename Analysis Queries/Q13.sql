-- 13. Most Competitive Matches (Smallest Goal Difference)
SELECT 
    g.game_id,
    g.season,
    g.home_club_name AS home_team,
    g.away_club_name AS away_team,
    g.home_club_goals,
    g.away_club_goals,
    ABS(g.home_club_goals - g.away_club_goals) AS goal_diff
FROM games g
WHERE g.home_club_goals IS NOT NULL AND g.away_club_goals IS NOT NULL
ORDER BY goal_diff ASC, g.season DESC
LIMIT 10;