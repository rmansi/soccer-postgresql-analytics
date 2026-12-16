-- =====================================================================
-- Soccer analytics schema (Transfermarkt "Player Scores" dataset)
-- 10 tables. Column order matches the cleaned CSV files exactly, because
-- 02_load.sql loads them by position.
--
-- Foreign keys are declared wherever the data supports them. Some
-- references are deliberately NOT enforced: the clubs table only covers
-- clubs in the leagues Transfermarkt tracks in detail (439 clubs), and the
-- players table only covers players with a profile. Share of rows with no
-- match in the full cleaned data:
--   games.home_club_id / away_club_id -> clubs          17.4% / 15.5%
--   club_games.club_id / opponent_id  -> clubs          16.4%
--   appearances.player_club_id        -> clubs           0.5%
--   game_events.club_id               -> clubs          16.3%
--   game_events.player_id             -> players        12.4%
--   game_lineups.player_id / club_id  -> players/clubs  11.0% / 13.6%
--   transfers.from_club_id / to_club_id -> clubs        64.4% / 54.3%
-- =====================================================================

DROP TABLE IF EXISTS game_lineups, game_events, appearances, club_games, transfers,
                     player_valuations, games, players, clubs, competitions CASCADE;

CREATE TABLE competitions (
    competition_id            varchar(10) PRIMARY KEY,
    competition_code          text NOT NULL,
    name                      text,
    sub_type                  text,
    type                      text,
    country_id                integer,
    country_name              text,
    domestic_league_code      varchar(10),
    confederation             text,
    url                       text,
    is_major_national_league  boolean
);

CREATE TABLE clubs (
    club_id                   integer PRIMARY KEY,
    club_code                 text NOT NULL,
    name                      text,
    domestic_competition_id   varchar(10) REFERENCES competitions (competition_id),
    total_market_value        numeric,          -- empty in the current Kaggle release
    squad_size                integer,
    average_age               numeric(4, 1),
    foreigners_number         integer,
    foreigners_percentage     numeric(5, 1),
    national_team_players     integer,
    stadium_name              text,
    stadium_seats             integer,
    net_transfer_record       text,             -- formatted text, e.g. '+€3.05m'
    coach_name                text,
    last_season               integer,
    url                       text
);

CREATE TABLE players (
    player_id                             integer PRIMARY KEY,
    first_name                            text,
    last_name                             text,
    name                                  text NOT NULL,
    last_season                           integer,
    current_club_id                       integer REFERENCES clubs (club_id),
    player_code                           text,
    country_of_birth                      text,
    city_of_birth                         text,
    country_of_citizenship                text,
    date_of_birth                         date,
    sub_position                          text,
    position                              text,
    foot                                  text,
    height_in_cm                          integer,
    contract_expiration_date              date,
    agent_name                            text,
    image_url                             text,
    url                                   text,
    current_club_domestic_competition_id  varchar(10),
    current_club_name                     text,
    market_value_in_eur                   bigint,
    highest_market_value_in_eur           bigint
);

CREATE TABLE games (
    game_id                 integer PRIMARY KEY,
    competition_id          varchar(10) NOT NULL REFERENCES competitions (competition_id),
    season                  integer NOT NULL,   -- year the season starts: 2022 = 2022-23
    round                   text,
    date                    date,
    home_club_id            integer,            -- not a FK: see header
    away_club_id            integer,            -- not a FK: see header
    home_club_goals         integer,
    away_club_goals         integer,
    home_club_position      integer,
    away_club_position      integer,
    home_club_manager_name  text,
    away_club_manager_name  text,
    stadium                 text,
    attendance              integer,
    referee                 text,
    url                     text,
    home_club_formation     text,
    away_club_formation     text,
    home_club_name          text,
    away_club_name          text,
    aggregate               text,
    competition_type        text
);

-- One row per club per game (two rows per game)
CREATE TABLE club_games (
    game_id                integer NOT NULL REFERENCES games (game_id),
    club_id                integer NOT NULL,    -- not a FK: see header
    own_goals              integer,
    own_position           integer,
    own_manager_name       text,
    opponent_id            integer,
    opponent_goals         integer,
    opponent_position      integer,
    opponent_manager_name  text,
    hosting                text CHECK (hosting IN ('Home', 'Away')),
    is_win                 smallint CHECK (is_win IN (0, 1)),
    PRIMARY KEY (game_id, club_id)
);

CREATE TABLE appearances (
    appearance_id           text PRIMARY KEY,   -- '<game_id>_<player_id>'
    game_id                 integer NOT NULL REFERENCES games (game_id),
    player_id               integer NOT NULL REFERENCES players (player_id),
    player_club_id          integer,            -- club the player played for in this game
    player_current_club_id  integer,
    date                    date,
    player_name             text,
    competition_id          varchar(10) REFERENCES competitions (competition_id),
    yellow_cards            integer,
    red_cards               integer,
    goals                   integer,
    assists                 integer,
    minutes_played          integer
);

CREATE TABLE game_events (
    game_event_id     text PRIMARY KEY,
    date              date,
    game_id           integer NOT NULL REFERENCES games (game_id),
    minute            integer,
    type              text,                     -- 'Goals', 'Cards', 'Substitutions', 'Shootout'
    club_id           integer,
    player_id         integer,
    description       text,
    player_in_id      integer,
    player_assist_id  integer
);

CREATE TABLE game_lineups (
    game_lineups_id  text PRIMARY KEY,
    game_id          integer NOT NULL REFERENCES games (game_id),
    player_id        integer,
    club_id          integer,
    player_name      text,
    type             text,                      -- 'starting_lineup' or 'substitutes'
    position         text,
    number           text,
    team_captain     smallint
);

CREATE TABLE player_valuations (
    player_id                            integer NOT NULL REFERENCES players (player_id),
    valuation_date                       date NOT NULL,
    market_value_in_eur                  bigint,
    current_club_id                      integer REFERENCES clubs (club_id),   -- club at the time of the valuation
    player_club_domestic_competition_id  varchar(10),
    PRIMARY KEY (player_id, valuation_date)
);

CREATE TABLE transfers (
    player_id            integer NOT NULL REFERENCES players (player_id),
    transfer_date        date NOT NULL,
    transfer_season      text,
    from_club_id         integer NOT NULL,      -- not a FK: see header
    to_club_id           integer NOT NULL,      -- not a FK: see header
    from_club_name       text,
    to_club_name         text,
    transfer_fee         bigint,
    market_value_in_eur  bigint,
    player_name          text,
    PRIMARY KEY (player_id, transfer_date, from_club_id, to_club_id)
);
