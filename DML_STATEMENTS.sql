COPY appearances(
    appearance_id,
    game_id,
    player_id,
    player_club_id,
    player_current_club_id,
    date,
    player_name,
    competition_id,
    yellow_cards,
    red_cards,
    goals,
    assists,
    minutes_played
)
FROM 'C:\Users\Hp\Desktop\master\Academics\Database Systems\Soccer Project\CIS - 556 Database Systems - Soccer Analysis Project\cleaned_data\cleaned_appearances.csv'
DELIMITER ','
CSV HEADER;

COPY club_games(
    game_id,
    club_id,
    own_goals,
    own_position,
    own_manager_name,
    opponent_id,
    opponent_goals,
    opponent_position,
    opponent_manager_name,
    hosting,
    is_win
)
FROM 'C:\Users\Hp\Desktop\master\Academics\Database Systems\Soccer Project\CIS - 556 Database Systems - Soccer Analysis Project\cleaned_data\cleaned_club_games.csv'
DELIMITER ','
CSV HEADER;


COPY clubs(
    club_id,
    club_code,
    club_name,
    domestic_competition_id,
    total_market_value,
    squad_size,
    average_age,
    foreigners_number,
    foreigners_percentage,
    national_team_players,
    stadium_name,
    stadium_seats,
    net_transfer_record,
    coach_name,
    last_season,
    filename,
    url
)
FROM 'C:\Users\Hp\Desktop\master\Academics\Database Systems\Soccer Project\CIS - 556 Database Systems - Soccer Analysis Project\cleaned_data\cleaned_clubs.csv'
DELIMITER ','
CSV HEADER;


COPY competitions(
    competition_id,
    competition_code,
    sub_type,
    country_id,
    country_name,
    domestic_league_code,
    confederation,
    url
)
FROM 'C:\Users\Hp\Desktop\master\Academics\Database Systems\Soccer Project\CIS - 556 Database Systems - Soccer Analysis Project\cleaned_data\cleaned_competitions.csv'
DELIMITER ','
CSV HEADER;

COPY game_events(
    game_event_id,
    game_id,
    club_id,
    player_id,
    description,
    player_in_id,
    player_assist_id
)
FROM 'C:\Users\Hp\Desktop\master\Academics\Database Systems\Soccer Project\CIS - 556 Database Systems - Soccer Analysis Project\cleaned_data\cleaned_game_events.csv'
DELIMITER ','
CSV HEADER;

COPY game_lineups(
    game_lineups_id,
    game_id,
    club_id,
    player_id,
    player_name,
    team_captain
)
FROM 'C:\Users\Hp\Desktop\master\Academics\Database Systems\Soccer Project\CIS - 556 Database Systems - Soccer Analysis Project\cleaned_data\cleaned_game_lineups.csv'
DELIMITER ','
CSV HEADER;

COPY games(
    game_id,
    competition_id,
    season,
    round,
    home_club_id,
    away_club_id,
    home_club_goals,
    away_club_goals,
    home_club_position,
    away_club_position,
    home_club_manager_name,
    away_club_manager_name,
    stadium,
    attendance,
    referee,
    url,
    home_club_formation,
    away_club_formation,
    home_club_name,
    away_club_name
)
FROM 'C:\Users\Hp\Desktop\master\Academics\Database Systems\Soccer Project\CIS - 556 Database Systems - Soccer Analysis Project\cleaned_data\cleaned_games.csv'
DELIMITER ','
CSV HEADER;


COPY player_valuations(
    player_id,
    valuation_date,
    market_value_in_eur,
    current_club_id,
    player_club_domestic_competition_id
)
FROM 'C:\Users\Hp\Desktop\master\Academics\Database Systems\Soccer Project\CIS - 556 Database Systems - Soccer Analysis Project\cleaned_data\cleaned_player_valuations.csv'
DELIMITER ','
CSV HEADER;

COPY players(
    player_id,
    first_name,
    last_name,
    last_season,
    current_club_id,
    player_code,
    country_of_birth,
    city_of_birth,
    country_of_citizenship,
    date_of_birth,
    sub_position,
    foot,
    height_in_cm,
    contract_expiration_date,
    agent_name,
    image_url,
    url,
    current_club_domestic_competition_id,
    current_club_name,
    market_value_in_eur,
    highest_market_value_in_eur
)
FROM 'D:\Downloads2\cleaned_players.csv'
DELIMITER ','
CSV HEADER;