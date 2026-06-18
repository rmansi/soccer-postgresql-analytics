-- ========================
-- Indexes for appearances
-- ========================
CREATE INDEX idx_appearances_game_id ON public.appearances(game_id);
CREATE INDEX idx_appearances_player_id ON public.appearances(player_id);
CREATE INDEX idx_appearances_player_club_id ON public.appearances(player_club_id);
CREATE INDEX idx_appearances_date ON public.appearances(date);
CREATE INDEX idx_appearances_goals ON public.appearances(goals);

-- ======================
-- Indexes for club_games
-- ======================
CREATE INDEX idx_club_games_game_id ON public.club_games(game_id);
CREATE INDEX idx_club_games_club_id ON public.club_games(club_id);
CREATE INDEX idx_club_games_is_win ON public.club_games(is_win);

-- ===================
-- Indexes for clubs
-- ===================
CREATE INDEX idx_clubs_club_id ON public.clubs(club_id);
CREATE INDEX idx_clubs_club_code ON public.clubs(club_code);
CREATE INDEX idx_clubs_domestic_competition_id ON public.clubs(domestic_competition_id);

-- =========================
-- Indexes for competitions
-- =========================
CREATE INDEX idx_competitions_competition_id ON public.competitions(competition_id);
CREATE INDEX idx_competitions_country_id ON public.competitions(country_id);

-- =======================
-- Indexes for game_events
-- =======================
CREATE INDEX idx_game_events_game_id ON public.game_events(game_id);
CREATE INDEX idx_game_events_player_id ON public.game_events(player_id);
CREATE INDEX idx_game_events_club_id ON public.game_events(club_id);

-- =======================
-- Indexes for game_lineups
-- =======================
CREATE INDEX idx_game_lineups_game_id ON public.game_lineups(game_id);
CREATE INDEX idx_game_lineups_player_id ON public.game_lineups(player_id);
CREATE INDEX idx_game_lineups_club_id ON public.game_lineups(club_id);

-- ===================
-- Indexes for games
-- ===================
CREATE INDEX idx_games_game_id ON public.games(game_id);
CREATE INDEX idx_games_competition_id ON public.games(competition_id);
CREATE INDEX idx_games_home_club_id ON public.games(home_club_id);
CREATE INDEX idx_games_away_club_id ON public.games(away_club_id);
CREATE INDEX idx_games_season ON public.games(season);

-- ===========================
-- Indexes for games_staging
-- ===========================
CREATE INDEX idx_games_staging_game_id ON public.games_staging(game_id);
CREATE INDEX idx_games_staging_home_club_id ON public.games_staging(home_club_id);
CREATE INDEX idx_games_staging_away_club_id ON public.games_staging(away_club_id);

-- ============================
-- Indexes for player_valuations
-- ============================
CREATE INDEX idx_player_valuations_player_id ON public.player_valuations(player_id);
CREATE INDEX idx_player_valuations_valuation_date ON public.player_valuations(valuation_date);
CREATE INDEX idx_player_valuations_current_club_id ON public.player_valuations(current_club_id);

-- ==================
-- Indexes for players
-- ==================
CREATE INDEX idx_players_player_id ON public.players(player_id);
CREATE INDEX idx_players_current_club_id ON public.players(current_club_id);
CREATE INDEX idx_players_market_value ON public.players(market_value_in_eur);
CREATE INDEX idx_players_country_of_birth ON public.players(country_of_birth);
