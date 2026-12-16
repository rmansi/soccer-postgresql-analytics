-- =====================================================================
-- Secondary indexes.
-- Primary keys already create unique indexes on clubs(club_id),
-- competitions(competition_id), games(game_id), players(player_id),
-- club_games(game_id, club_id), player_valuations(player_id, valuation_date)
-- and transfers(player_id, ...), so the original single-column indexes on
-- those columns were dropped as redundant. Indexes on a tiny table
-- (competitions) and on a 0/1 flag (club_games.is_win) were dropped too:
-- the planner would not use them.
-- scripts/benchmark.py drops and recreates every index in this file.
-- =====================================================================

-- appearances: the largest table; joined to games and players, filtered by club and date
CREATE INDEX idx_appearances_game_id        ON appearances (game_id);
CREATE INDEX idx_appearances_player_id      ON appearances (player_id);
CREATE INDEX idx_appearances_player_club_id ON appearances (player_club_id);
CREATE INDEX idx_appearances_date           ON appearances (date);
CREATE INDEX idx_appearances_goals          ON appearances (goals);   -- used by Query 1's MIN(goals) subquery

-- club_games: look up all games of one club
CREATE INDEX idx_club_games_club_id ON club_games (club_id);

-- clubs
CREATE INDEX idx_clubs_domestic_competition_id ON clubs (domestic_competition_id);

-- game_events
CREATE INDEX idx_game_events_game_id   ON game_events (game_id);
CREATE INDEX idx_game_events_player_id ON game_events (player_id);
CREATE INDEX idx_game_events_type      ON game_events (type);

-- game_lineups
CREATE INDEX idx_game_lineups_game_id   ON game_lineups (game_id);
CREATE INDEX idx_game_lineups_player_id ON game_lineups (player_id);

-- games: filter by competition and season together, look up a club's games
CREATE INDEX idx_games_competition_season ON games (competition_id, season);
CREATE INDEX idx_games_home_club_id       ON games (home_club_id);
CREATE INDEX idx_games_away_club_id       ON games (away_club_id);

-- player_valuations (player_id is covered by the primary key)
CREATE INDEX idx_player_valuations_current_club_id ON player_valuations (current_club_id);

-- players
CREATE INDEX idx_players_current_club_id ON players (current_club_id);
