
--
-- Name: appearances; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.appearances (
    appearance_id text NOT NULL,
    game_id integer,
    player_id integer,
    player_club_id integer,
    player_current_club_id integer,
    date date,
    player_name text,
    competition_id text,
    yellow_cards integer,
    red_cards integer,
    goals integer,
    assists integer,
    minutes_played integer
);


--
-- Name: club_games; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.club_games (
    game_id integer,
    club_id double precision,
    own_goals double precision,
    own_position double precision,
    own_manager_name character varying(80),
    opponent_id double precision,
    opponent_goals double precision,
    opponent_position double precision,
    opponent_manager_name character varying(80),
    hosting character varying(10),
    is_win integer
);


--
-- Name: clubs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clubs (
    club_id integer,
    club_code character varying(50),
    domestic_competition_id character varying(10),
    total_market_value double precision,
    squad_size double precision,
    average_age double precision,
    foreigners_number integer,
    foreigners_percentage double precision,
    national_team_players integer,
    stadium_name character varying(100),
    stadium_seats integer,
    net_transfer_record character varying(20),
    coach_name character varying(80),
    last_season integer,
    filename character varying(100),
    url text
);

--
-- Name: competitions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.competitions (
    competition_id character varying(10),
    competition_code character varying(100),
    sub_type character varying(50),
    country_id integer,
    country_name character varying(50),
    domestic_league_code character varying(10),
    confederation character varying(50),
    url text
);

--
-- Name: game_events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.game_events (
    game_event_id character varying(50),
    game_id integer,
    club_id integer,
    player_id integer,
    description text,
    player_in_id double precision,
    player_assist_id double precision
);


--
-- Name: game_lineups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.game_lineups (
    game_lineups_id character varying(50),
    game_id integer,
    club_id integer,
    player_id integer,
    player_name character varying(100),
    team_captain boolean
);

--
-- Name: games; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.games (
    game_id integer,
    competition_id character varying(10),
    season integer,
    round character varying(30),
    home_club_id double precision,
    away_club_id double precision,
    home_club_goals double precision,
    away_club_goals double precision,
    home_club_position double precision,
    away_club_position double precision,
    home_club_manager_name character varying(100),
    away_club_manager_name character varying(100),
    stadium character varying(100),
    attendance double precision,
    referee character varying(100),
    url text,
    home_club_formation character varying(50),
    away_club_formation character varying(50),
    home_club_name character varying(100),
    away_club_name character varying(100)
);

--
-- Name: games_staging; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.games_staging (
    game_id integer,
    competition_id character varying(10),
    season integer,
    round character varying(30),
    home_club_id double precision,
    away_club_id double precision,
    home_club_goals integer,
    away_club_goals integer,
    home_club_position double precision,
    away_club_position double precision,
    home_club_manager_name character varying(100),
    away_club_manager_name character varying(100),
    stadium character varying(100),
    attendance double precision,
    referee character varying(100),
    url text,
    home_club_formation character varying(20),
    away_club_formation character varying(20),
    home_club_name character varying(100),
    away_club_name character varying(100)
);

--
-- Name: player_valuations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.player_valuations (
    player_id integer,
    valuation_date date,
    market_value_in_eur bigint,
    current_club_id integer,
    player_club_domestic_competition_id character varying(10)
);

--
-- Name: players; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.players (
    player_id integer,
    first_name character varying(50),
    last_name character varying(50),
    last_season integer,
    current_club_id integer,
    player_code character varying(100),
    country_of_birth character varying(50),
    city_of_birth character varying(200),
    country_of_citizenship character varying(50),
    date_of_birth timestamp without time zone,
    sub_position character varying(50),
    foot character varying(20),
    height_in_cm double precision,
    contract_expiration_date character varying(50),
    agent_name character varying(100),
    image_url text,
    url text,
    current_club_domestic_competition_id character varying(10),
    current_club_name character varying(100),
    market_value_in_eur double precision,
    highest_market_value_in_eur double precision
);


