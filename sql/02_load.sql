-- =====================================================================
-- Load the cleaned CSV files with psql's client-side \copy.
--
-- The folder defaults to /data (the Docker setup mounts data/sample there).
-- Running psql yourself, pass the folder as a variable, e.g.
--   psql -d soccer -v data_dir=data/sample -f sql/02_load.sql
-- Parents are loaded before children so the foreign keys are satisfied.
-- =====================================================================

\if :{?data_dir}
\else
    \set data_dir /data
\endif
\echo Loading CSV files from :data_dir
\cd :data_dir

\copy competitions      FROM 'competitions.csv'      WITH (FORMAT csv, HEADER true)
\copy clubs             FROM 'clubs.csv'             WITH (FORMAT csv, HEADER true)
\copy players           FROM 'players.csv'           WITH (FORMAT csv, HEADER true)
\copy games             FROM 'games.csv'             WITH (FORMAT csv, HEADER true)
\copy club_games        FROM 'club_games.csv'        WITH (FORMAT csv, HEADER true)
\copy appearances       FROM 'appearances.csv'       WITH (FORMAT csv, HEADER true)
\copy game_events       FROM 'game_events.csv'       WITH (FORMAT csv, HEADER true)
\copy game_lineups      FROM 'game_lineups.csv'      WITH (FORMAT csv, HEADER true)
\copy player_valuations FROM 'player_valuations.csv' WITH (FORMAT csv, HEADER true)
\copy transfers         FROM 'transfers.csv'         WITH (FORMAT csv, HEADER true)
